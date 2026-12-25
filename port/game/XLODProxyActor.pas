unit XLODProxyActor;
{$I oc3.inc}

{ The LOD proxy actor of the native unit XLODProxyActor (RTTI unit name): TXLODProxyActor (VMT 0x568730,
  InstanceSize 0x138), a scene object that renders a shared TXLODActor (the master) with its own animation
  state. Before the master is progressed or rendered the proxy pushes its state into it (0x568A78) and takes it
  back afterwards (0x568920); the master's TagObject names the proxy whose state it currently holds.
  Ported from this repository's decomp/ recovery (template and pilot bodies) and the disassembly of
  decomp/game-g/cossacks.exe. Field order and types follow port/decl/XLODProxyActor.pas (offsets of the 32-bit
  game in braces); the fields are public because other game units read and write them directly. Virtual
  overrides keep the name of the slot's introducing method (Sub_<VA of the introducer>); routines without a
  recovered name are Sub_<own VA>. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWTexture, OSWScene, OSWVectorFileObjects, XLODActor;

type
  TXLODProxyActor = class;

  { the event at +$120: called after the proxy switched to the actor of another LOD level (0x56A168, 0x56A364) }
  TXLODProxyActorMasterChangedEvent = procedure(Sender: TObject; OldMaster: TXLODActor) of object;

  TXLODProxyActor = class(TOSWBaseSceneObject)
  public
    FMasterObject: TXLODActor; { A0 } { decl: TOSWBaseMesh (nearest declared ancestor); the code uses TXLODActor }
    FLOD: Integer; { A4 }               { index of the actor collection of the master (master +$15C) }
    FField0627: Integer; { A8 }         { LOD level inside that collection (master +$160) }
    Member0012: Integer; { AC }         { play range start (master DirectStartFrame) }
    Member0011: Integer; { B0 }         { play range end (master DirectEndFrame) }
    FCurrentFrame: Integer; { B4 }
    FFrameDelta: Single; { B8 }
    FField0959: Integer; { BC }         { current blend frame, -1 = no blend (master CurrentFrameBlend) }
    FMaxFrameBlend: Integer; { C0 }
    FMinFrameBlend: Integer; { C4 }
    FStartFrame: Integer; { C8 }        { blend start (master StartFrameBlend) }
    FEndFrame: Integer; { CC }          { blend end (master EndFrameBlend) }
    FAnimationMode: Byte; { D0 }
    FOnFrameChanged: TNotifyEvent; { D8 }
    FOnEndFrameReached: TNotifyEvent; { E0 }
    FOnStartFrameReached: TNotifyEvent; { E8 }
    Member0060: Integer; { F0 }         { index of the current animation }
    FMaterialIndex: Integer; { F4 }
    FIntervalFactor: Single; { F8 }
    FOnMaterialChanged: TNotifyEvent; { 100 }
    FProgressTimes: TProgressTimes; { 108 } { decl: array[0..3] of Integer (16 bytes) }
    FLastProgressTime: Double; { 118 }
    FField0545: TXLODProxyActorMasterChangedEvent; { 120 } { decl: TNotifyEvent; called with two arguments }
    FField0211: Boolean; { 128 }
    FLastFrame: Integer; { 12C }        { pending range: frame, -1 = none }
    FField0597: Integer; { 130 }        { pending range start }
    FField0589: Integer; { 134 }        { pending range end }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;    { 0x569C54 }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x568D48 }
    procedure Assign(Source: TPersistent); override;                                     { 0x568E3C }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;                { slot 12, 0x568FE4 }
    function Sub_004CAB0C: AnsiString; override;                                         { slot 17, 0x568CD4 }
    function Sub_004C99EC: Boolean; override;                                            { slot 18, 0x569194 }
    function Sub_004CA690: TVector; override;                                            { slot 21, 0x5691D4 }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;                                { slot 25, 0x569208 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 38, 0x56905C }

    procedure Sub_00568820;                                     { applies the pending range }
    procedure Sub_005688DC;                                     { pushes frame and animation mode }
    procedure Sub_00568904;                                     { pushes the frame }
    procedure Sub_00568920;                                     { takes the state back from the master }
    procedure Sub_00568A78;                                     { pushes the state into the master }
    function Sub_00568BDC: AnsiString;                          { name of the current actor collection }
    procedure Sub_00568C20(const AName: AnsiString);            { selects an actor collection by name }
    procedure Sub_00568C48(Index: Integer);                     { selects an actor collection by index }
    function Sub_00568C70: TOSWMaterialLibrary;                 { the master's material library }
    function Sub_00568C80: Integer;                             { number of materials }
    function Sub_00568C8C: AnsiString;                          { material name }
    procedure Sub_00568CB4(const AName: AnsiString);            { set material by name }
    procedure Sub_00568FF8(const ProgressTime: TProgressTimes); { progresses the master now }
    procedure Sub_00569104(var rci: TRenderContextInfo; Distance2: Single); { renders with a given distance }
    function Sub_00569340(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector;
      Triangle: PXLODPickInfo): Boolean;                        { ray cast with the hit triangle }
    function Sub_005694DC(M1, M2: TMatrix; const RayStart, RayVector: TVector;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00569710(const RayStart, RayVector: TVector; A, B: Single;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00569740(M1, M2: TMatrix; const RayStart, RayVector: TVector; A, B: Single;
      IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_00569A74(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
    procedure Sub_00569BAC(var AMin, AMax: TAffineVector);      { bounding box }
    function Sub_00569C0C: TAffineVector;                       { extent of the current LOD item }
    procedure Sub_00569C6C(const AName: AnsiString; Blend: Boolean); { play animation by name }
    procedure Sub_00569C98;                                     { clips the blend range }
    procedure Sub_00569D28;                                     { starts a blend (forward) }
    procedure Sub_00569EB0;                                     { starts a blend }
    procedure Sub_0056A038(Position: Single);                   { set relative position }
    procedure Sub_0056A0B0(Source: TXLODProxyActor);            { copies the animation state }
    procedure Sub_0056A168(Index: Integer; Blend: Boolean);     { play animation by index }
    function Sub_0056A364(Level: Integer): Boolean;             { switch to the actor of another LOD level }
    procedure Sub_0056A49C(var FrameToBlend, BlendStart, BlendEnd: Integer);
    procedure Sub_0056A4EC(FrameToBlend, BlendStart, BlendEnd: Integer);
    function Sub_0056A530: Integer;                             { frame count }
    function Sub_0056A5A0: AnsiString;                          { name of the current animation }
    procedure Sub_0056A5F4(const AName: AnsiString);
    procedure Sub_0056A5FC(Index: Integer);
    function Sub_0056A604: Single;                              { relative position }
    procedure Sub_0056A63C(Position: Single);
    procedure Sub_0056A690(const ProgressTime: TProgressTimes);

    property MasterObject: TXLODActor read FMasterObject write FMasterObject;
    property MinFrameBlend: Integer read FMinFrameBlend write FMinFrameBlend;
    property MaxFrameBlend: Integer read FMaxFrameBlend write FMaxFrameBlend;
    property IntervalFactor: Single read FIntervalFactor write FIntervalFactor;
    property StartFrame: Integer read FStartFrame write FStartFrame;
    property EndFrame: Integer read FEndFrame write FEndFrame;
    property Field0211: Boolean read FField0211 write FField0211;
    property LastFrame: Integer read FLastFrame write FLastFrame;
    property Field0597: Integer read FField0597 write FField0597;
    property Field0589: Integer read FField0589 write FField0589;
  end;

{ 0x00568C70 called as a routine by other units }
function Sub_00568C70(A0: TXLODProxyActor): TOSWMaterialLibrary;

implementation

uses
  OSWGeometry, OSWPersistentClasses, XBaseActor, XLODActorLibrary;

const
  { 0x008F4B44: the identity homogeneous matrix }
  cIdentityHmgMatrix: TMatrix = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1));
  { 0x008F4BD4: the Single 1E-40 (bit pattern $000116C2) }
  G008F4BD4_Bits: LongWord = $000116C2;

function Sub_00568C70(A0: TXLODProxyActor): TOSWMaterialLibrary;
begin
  Result := A0.Sub_00568C70;
end;

{ TXLODProxyActor }

{ 0x568820 }
procedure TXLODProxyActor.Sub_00568820;
var
  Negative: Integer;
  D: TXLODActor;
begin
  if FLastFrame <> -1 then
  begin
    FField0959 := -1;
    if FAnimationMode = 0 then
      FCurrentFrame := FField0589
    else
      FCurrentFrame := FLastFrame;
    Member0012 := FField0597;
    Member0011 := FField0589;
    FLastFrame := -1;
    D := FMasterObject;
    if Self = D.TagObject then
    begin
      D.CurrentFrameBlend := FField0959;
      D.DirectStartFrame := Member0012;
      D.DirectEndFrame := Member0011;
      D.DirectCurrentFrame := FCurrentFrame;
    end;
  end
  else
  begin
    Negative := -1;
    FField0959 := Negative;
    if Self = FMasterObject.TagObject then
      FMasterObject.CurrentFrameBlend := Negative;
  end;
end;

{ 0x5688DC }
procedure TXLODProxyActor.Sub_005688DC;
var
  T0: TXLODActor;
begin
  T0 := FMasterObject;
  if Self <> T0.TagObject then
    Exit;
  T0.DirectCurrentFrame := FCurrentFrame;
  T0.AnimationMode := TActorAnimationMode(FAnimationMode);
end;

{ 0x568904 }
procedure TXLODProxyActor.Sub_00568904;
begin
  if FMasterObject.TagObject = Self then
    FMasterObject.DirectCurrentFrame := FCurrentFrame;
end;

{ 0x568920 }
procedure TXLODProxyActor.Sub_00568920;
var
  P: TXLODActor;
begin
  P := FMasterObject;
  P.TagObject := nil;
  FLOD := P.FActorIndex;
  FField0627 := P.FLODIndex;
  FCurrentFrame := P.DirectCurrentFrame;
  FFrameDelta := P.CurrentFrameDelta;
  FField0959 := P.CurrentFrameBlend;
  if P.AnimationMode = aamNone then
  begin
    FField0959 := -1;
    if FLastFrame <> -1 then
    begin
      FCurrentFrame := FField0589;
      Member0012 := FField0597;
      Member0011 := FField0589;
      FLastFrame := -1;
    end;
    FAnimationMode := 0;
  end;
  P.OnFrameChanged := nil;
  P.OnEndFrameReached := nil;
  P.OnStartFrameReached := nil;
  P.Interval := P.OrignInterval;
  if (FLastFrame <> -1) and (FField0959 = -1) then
  begin
    if (Member0012 <> FField0597) or (FField0589 <> Member0011) or (Member0012 > FCurrentFrame) or
      (FCurrentFrame > Member0011) then
    begin
      Sub_00569EB0;
      FCurrentFrame := FLastFrame;
      Member0012 := FField0597;
      Member0011 := FField0589;
      Sub_00569C98;
    end;
    FLastFrame := -1;
  end;
end;

{ 0x568A78 }
procedure TXLODProxyActor.Sub_00568A78;
var
  L0: TXLODActor;
begin
  if (FLastFrame <> -1) and (FField0959 <> -1) then
    if FCurrentFrame + FMinFrameBlend > Member0011 then
      FCurrentFrame := FCurrentFrame - 1;
  L0 := FMasterObject;
  L0.TagObject := Self;
  L0.FActorIndex := FLOD;
  L0.FLODIndex := FField0627;
  L0.Sub_005674DC;
  L0.DirectStartFrame := Member0012;
  L0.DirectEndFrame := Member0011;
  if (FCurrentFrame > Member0011) or (FCurrentFrame < Member0012) then
    FCurrentFrame := Member0012;
  L0.DirectCurrentFrame := FCurrentFrame;
  L0.CurrentFrameDelta := FFrameDelta;
  L0.AnimationMode := TActorAnimationMode(FAnimationMode);
  L0.CurrentFrameBlend := FField0959;
  L0.StartFrameBlend := FStartFrame;
  L0.EndFrameBlend := FEndFrame;
  L0.OnFrameChanged := FOnFrameChanged;
  L0.OnEndFrameReached := FOnEndFrameReached;
  L0.OnStartFrameReached := FOnStartFrameReached;
  if FIntervalFactor > PSingle(@G008F4BD4_Bits)^ then
  begin
    L0.Interval := Sub_004A6A5C(L0.OrignInterval / FIntervalFactor);
    Exit;
  end;
  L0.Interval := 0;
end;

{ 0x568BDC }
function TXLODProxyActor.Sub_00568BDC: AnsiString;
begin
  if FMasterObject.Sub_0056566C(FLOD) then
  begin
    Result := FMasterObject.Sub_005658F4(FLOD).FName;
    Exit;
  end;
  Result := '';
end;

{ 0x568C20 }
procedure TXLODProxyActor.Sub_00568C20(const AName: AnsiString);
var
  T0: TXLODActorCollection;
begin
  T0 := FMasterObject.Sub_00565904(AName);
  if T0 = nil then
    Exit;
  FLOD := T0.FIndex;
  FField0627 := 0;
end;

{ 0x568C48 }
procedure TXLODProxyActor.Sub_00568C48(Index: Integer);
begin
  if not FMasterObject.Sub_0056566C(Index) then
    Exit;
  FLOD := Index;
  FField0627 := 0;
end;

{ 0x568C70 }
function TXLODProxyActor.Sub_00568C70: TOSWMaterialLibrary;
begin
  Result := FMasterObject.Material.MaterialLibrary;
end;

{ 0x568C80 }
function TXLODProxyActor.Sub_00568C80: Integer;
begin
  Result := FMasterObject.Sub_0055272C;
end;

{ 0x568C8C }
function TXLODProxyActor.Sub_00568C8C: AnsiString;
begin
  Result := Sub_00568C70.Materials.Sub_004F0BE4(FMaterialIndex).Name;
end;

{ 0x568CB4 }
procedure TXLODProxyActor.Sub_00568CB4(const AName: AnsiString);
begin
  FMaterialIndex := Sub_00568C70.Materials.Sub_004F0DB4(AName);
end;

{ 0x568CD4 }
function TXLODProxyActor.Sub_004CAB0C: AnsiString;
begin
  Result := 'TXLODProxyActor-' + Parent.Sub_004CAB0C;
end;

{ 0x568D48 }
constructor TXLODProxyActor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];   { the byte constant 0x568E38 = $09 }
  FMasterObject := nil;
  FLOD := 0;
  FField0627 := 0;
  FMaterialIndex := -1;
  Member0012 := 0;
  Member0011 := 0;
  FCurrentFrame := 0;
  FFrameDelta := 0;
  FField0959 := -1;
  FMaxFrameBlend := 8;
  FMinFrameBlend := 6;
  FStartFrame := -1;
  FEndFrame := -1;
  FAnimationMode := 0;
  Member0060 := 0;
  FIntervalFactor := 1.0;
  FField0211 := True;
  FLastFrame := -1;
  FField0597 := -1;
  FField0589 := -1;
end;

{ 0x568E3C }
procedure TXLODProxyActor.Assign(Source: TPersistent);
var
  A: TXLODProxyActor;
begin
  if Source is TXLODProxyActor then
  begin
    A := TXLODProxyActor(Source);
    FMasterObject := A.FMasterObject;
    FLOD := A.FLOD;
    FField0627 := A.FField0627;
    Member0012 := A.Member0012;
    Member0011 := A.Member0011;
    FCurrentFrame := A.FCurrentFrame;
    FFrameDelta := A.FFrameDelta;
    FField0959 := A.FField0959;
    FMaxFrameBlend := A.FMaxFrameBlend;
    FMinFrameBlend := A.FMinFrameBlend;
    FStartFrame := A.FStartFrame;
    FEndFrame := A.FEndFrame;
    FAnimationMode := A.FAnimationMode;
    FOnFrameChanged := A.FOnFrameChanged;
    FOnEndFrameReached := A.FOnEndFrameReached;
    FOnStartFrameReached := A.FOnStartFrameReached;
    Member0060 := A.Member0060;
    FMaterialIndex := A.FMaterialIndex;
    FIntervalFactor := A.FIntervalFactor;
    FOnMaterialChanged := A.FOnMaterialChanged;
    FProgressTimes := A.FProgressTimes;
    FLastProgressTime := A.FLastProgressTime;
    FField0211 := A.FField0211;
    FLastFrame := A.FLastFrame;
    FField0597 := A.FField0597;
    FField0589 := A.FField0589;
  end;
  inherited Assign(Source);
end;

{ 0x568FE4 }
procedure TXLODProxyActor.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FProgressTimes := ProgressTime;
end;

{ 0x568FF8 }
procedure TXLODProxyActor.Sub_00568FF8(const ProgressTime: TProgressTimes);
var
  L: TProgressTimes;
begin
  if ProgressTime.newTime > FLastProgressTime then
  begin
    Sub_00568A78;
    L := ProgressTime;
    L.deltaTime := L.newTime - FLastProgressTime;
    FMasterObject.Sub_005524C0(L);
    FLastProgressTime := ProgressTime.newTime;
    Sub_00568920;
  end;
end;

{ 0x56905C }
procedure TXLODProxyActor.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  FMasterObject.FDistance2 := Sub_004A396C(rci.cameraPosition, Sub_004CA480^);
  FField0627 := FMasterObject.Sub_005658F4(FLOD).Sub_00562358(FMasterObject.FDistance2);
  Sub_00568A78;
  if FProgressTimes.newTime > FLastProgressTime then
  begin
    FMasterObject.Sub_005524C0(FProgressTimes);
    FLastProgressTime := FProgressTimes.newTime;
  end;
  FMasterObject.Sub_00565974(rci);
  Sub_00568920;
end;

{ 0x569104 }
procedure TXLODProxyActor.Sub_00569104(var rci: TRenderContextInfo; Distance2: Single);
var
  L: TXLODActor;
begin
  L := FMasterObject;
  L.FDistance2 := Distance2;
  FField0627 := L.Sub_005658F4(FLOD).Sub_00562358(Distance2);
  Sub_00568A78;
  if FProgressTimes.newTime > FLastProgressTime then
  begin
    FMasterObject.Sub_005524C0(FProgressTimes);
    FLastProgressTime := FProgressTimes.newTime;
  end;
  FMasterObject.Sub_00565974(rci);
  Sub_00568920;
end;

{ 0x569194 }
function TXLODProxyActor.Sub_004C99EC: Boolean;
var
  L0: Integer;
begin
  L0 := FMaterialIndex;
  if L0 >= 0 then
    if L0 < Sub_00568C80 then
    begin
      Result := Sub_00568C70.Materials.Sub_004F0BE4(FMaterialIndex).Material.Sub_004EFD28;
      Exit;
    end;
  Result := False;
end;

{ 0x5691D4 }
function TXLODProxyActor.Sub_004CA690: TVector;
var
  E: TXLODActor;
begin
  E := FMasterObject;
  if E <> nil then
    Result := E.Sub_005658F4(FLOD).Sub_00562470
  else
    Result := inherited Sub_004CA690;
end;

{ 0x569208 }
function TXLODProxyActor.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
var
  V1, V2: TVector;
begin
  if FMasterObject <> nil then
  begin
    Sub_004A229C(V1, Parent.Sub_004CA4D8(RayStart));
    Sub_004A229C(V1, FMasterObject.Sub_004CA518(V1));
    Sub_004A229C(V2, Parent.Sub_004CA4D8(RayVector));
    Sub_004A229C(V2, FMasterObject.Sub_004CA518(V2));
    Sub_004A3418(V2);
    Result := FMasterObject.Sub_00565C90(FLOD, V1, V2, IntersectPoint, IntersectNormal);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        Sub_004A229C(IntersectPoint^, FMasterObject.Sub_004CA4D8(IntersectPoint^));
        Sub_004A229C(IntersectPoint^, Parent.Sub_004CA518(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        Sub_004A229C(IntersectNormal^, FMasterObject.Sub_004CA4D8(IntersectNormal^));
        Sub_004A229C(IntersectNormal^, Parent.Sub_004CA518(IntersectNormal^));
      end;
    end;
  end
  else
    Result := False;
end;

{ 0x569340 }
function TXLODProxyActor.Sub_00569340(const RayStart, RayVector: TVector; IntersectPoint,
  IntersectNormal: PVector; Triangle: PXLODPickInfo): Boolean;
var
  V1, V2: TVector;
  I: Integer;
begin
  if FMasterObject <> nil then
  begin
    Sub_004A229C(V1, Parent.Sub_004CA4D8(RayStart));
    Sub_004A229C(V1, FMasterObject.Sub_004CA518(V1));
    Sub_004A229C(V2, Parent.Sub_004CA4D8(RayVector));
    Sub_004A229C(V2, FMasterObject.Sub_004CA518(V2));
    Sub_004A3418(V2);
    Result := FMasterObject.Sub_00565CC0(FLOD, V1, V2, IntersectPoint, IntersectNormal, Triangle);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        Sub_004A229C(IntersectPoint^, FMasterObject.Sub_004CA4D8(IntersectPoint^));
        Sub_004A229C(IntersectPoint^, Parent.Sub_004CA518(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        Sub_004A229C(IntersectNormal^, FMasterObject.Sub_004CA4D8(IntersectNormal^));
        Sub_004A229C(IntersectNormal^, Parent.Sub_004CA518(IntersectNormal^));
      end;
      if Triangle <> nil then
        for I := 0 to 2 do
        begin
          Sub_004A21B4(Triangle^.Vertex[I], FMasterObject.Sub_004CA4F8(Triangle^.Vertex[I]));
          Sub_004A21B4(Triangle^.Vertex[I], Parent.Sub_004CA538(Triangle^.Vertex[I]));
        end;
    end;
  end
  else
    Result := False;
end;

{ 0x5694DC }
function TXLODProxyActor.Sub_005694DC(M1, M2: TMatrix; const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector): Boolean;
var
  X1, X2: TVector;
begin
  if FMasterObject <> nil then
  begin
    Sub_004A229C(X1, Parent.Sub_004CA4D8(RayStart));
    X1 := Sub_004A4814(X1, M2);
    Sub_004A229C(X1, FMasterObject.Sub_004CA518(X1));
    Sub_004A229C(X2, Parent.Sub_004CA4D8(RayVector));
    X2 := Sub_004A4814(X2, M2);
    Sub_004A229C(X2, FMasterObject.Sub_004CA518(X2));
    Sub_004A3418(X2);
    Result := FMasterObject.Sub_00565D14(FLOD, X1, X2, IntersectPoint, IntersectNormal);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        Sub_004A229C(IntersectPoint^, FMasterObject.Sub_004CA4D8(IntersectPoint^));
        IntersectPoint^ := Sub_004A4814(IntersectPoint^, M1);
        Sub_004A229C(IntersectPoint^, Parent.Sub_004CA518(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        Sub_004A229C(IntersectNormal^, FMasterObject.Sub_004CA4D8(IntersectNormal^));
        IntersectNormal^ := Sub_004A4814(IntersectNormal^, M1);
        Sub_004A229C(IntersectNormal^, Parent.Sub_004CA518(IntersectNormal^));
      end;
    end;
  end
  else
    Result := False;
end;

{ 0x569710 }
function TXLODProxyActor.Sub_00569710(const RayStart, RayVector: TVector; A, B: Single;
  IntersectPoint, IntersectNormal: PVector): Boolean;
begin
  Result := Sub_00569740(cIdentityHmgMatrix, cIdentityHmgMatrix, RayStart, RayVector, A, B, IntersectPoint,
    IntersectNormal);
end;

{ 0x569740 }
function TXLODProxyActor.Sub_00569740(M1, M2: TMatrix; const RayStart, RayVector: TVector; A, B: Single;
  IntersectPoint, IntersectNormal: PVector): Boolean;
var
  V3, V4, V1, V2: TVector;
begin
  if FMasterObject <> nil then
  begin
    V1[0] := A;
    V1[1] := 0;
    V1[2] := 0;
    V1[3] := 0;
    Sub_004A229C(V1, Parent.Sub_004CA4D8(V1));
    Sub_004A229C(V1, FMasterObject.Sub_004CA518(V1));
    V2[0] := B;
    V2[1] := 0;
    V2[2] := 0;
    V2[3] := 0;
    Sub_004A229C(V2, Parent.Sub_004CA4D8(V2));
    Sub_004A229C(V2, FMasterObject.Sub_004CA518(V2));
    Sub_004A229C(V3, Parent.Sub_004CA4D8(RayStart));
    V3 := Sub_004A4814(V3, M2);
    Sub_004A229C(V3, FMasterObject.Sub_004CA518(V3));
    Sub_004A229C(V4, Parent.Sub_004CA4D8(RayVector));
    V4 := Sub_004A4814(V4, M2);
    Sub_004A229C(V4, FMasterObject.Sub_004CA518(V4));
    Sub_004A3418(V4);
    Result := FMasterObject.Sub_00565D64(FLOD, V3, V4, Sub_004A3224(V1), Sub_004A3224(V2), IntersectPoint,
      IntersectNormal);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        Sub_004A229C(IntersectPoint^, FMasterObject.Sub_004CA4D8(IntersectPoint^));
        IntersectPoint^ := Sub_004A4814(IntersectPoint^, M1);
        Sub_004A229C(IntersectPoint^, Parent.Sub_004CA518(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        Sub_004A229C(IntersectNormal^, FMasterObject.Sub_004CA4D8(IntersectNormal^));
        IntersectNormal^ := Sub_004A4814(IntersectNormal^, M1);
        Sub_004A229C(IntersectNormal^, Parent.Sub_004CA518(IntersectNormal^));
      end;
    end;
  end
  else
    Result := False;
end;

{ 0x569A74 }
function TXLODProxyActor.Sub_00569A74(const RayStart, RayVector: TVector; IntersectPoint,
  IntersectNormal: PVector): Boolean;
var
  V1, V2: TVector;
begin
  if FMasterObject <> nil then
  begin
    Sub_004A229C(V1, Parent.Sub_004CA4D8(RayStart));
    Sub_004A229C(V1, FMasterObject.Sub_004CA518(V1));
    Sub_004A229C(V2, Parent.Sub_004CA4D8(RayVector));
    Sub_004A229C(V2, FMasterObject.Sub_004CA518(V2));
    Sub_004A3418(V2);
    Result := FMasterObject.Sub_00565D14(FLOD, V1, V2, IntersectPoint, IntersectNormal);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        Sub_004A229C(IntersectPoint^, FMasterObject.Sub_004CA4D8(IntersectPoint^));
        Sub_004A229C(IntersectPoint^, Parent.Sub_004CA518(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        Sub_004A229C(IntersectNormal^, FMasterObject.Sub_004CA4D8(IntersectNormal^));
        Sub_004A229C(IntersectNormal^, Parent.Sub_004CA518(IntersectNormal^));
      end;
    end;
  end
  else
    Result := False;
end;

{ 0x569BAC }
procedure TXLODProxyActor.Sub_00569BAC(var AMin, AMax: TAffineVector);
begin
  if Assigned(FMasterObject) then
    FMasterObject.Sub_005658F4(FLOD).Sub_005624AC(AMin, AMax)
  else
  begin
    Sub_004A2188(AMin, -0.5, -0.5, -0.5);
    Sub_004A2188(AMax, 0.5, 0.5, 0.5);
  end;
end;

{ 0x569C0C }
function TXLODProxyActor.Sub_00569C0C: TAffineVector;
begin
  if FMasterObject <> nil then
    Result := FMasterObject.Sub_00565958(FLOD, FField0627).Sub_005610D0
  else
    Sub_004A2188(Result, 0.5, 0.5, 0.5);
end;

{ 0x569C54 }
procedure TXLODProxyActor.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation <> opRemove then
    Exit;
  if AComponent <> FMasterObject then
    Exit;
  FMasterObject := nil;
end;

{ 0x569C6C }
procedure TXLODProxyActor.Sub_00569C6C(const AName: AnsiString; Blend: Boolean);
begin
  Sub_0056A168(FMasterObject.Animations.Sub_005515FC(AName), Blend);
end;

{ 0x569C98 }
procedure TXLODProxyActor.Sub_00569C98;
begin
  if FField0959 > -1 then
  begin
    if FField0959 = FCurrentFrame then
    begin
      FField0959 := -1;
      if FMasterObject.TagObject = Self then
        FMasterObject.CurrentFrameBlend := FField0959;
      Exit;
    end;
    if (Member0011 - FCurrentFrame < FEndFrame - FField0959) and (Member0011 - FCurrentFrame > 0) then
    begin
      FEndFrame := Sub_004A6E54(Member0011 - FCurrentFrame + FField0959, FField0959, FEndFrame);
      if FMasterObject.TagObject = Self then
        FMasterObject.EndFrameBlend := FEndFrame;
    end;
  end;
end;

{ 0x569D28 }
procedure TXLODProxyActor.Sub_00569D28;
var
  N, M, D: Integer;
begin
  if FMasterObject.TagObject = Self then
  begin
    FField0959 := FMasterObject.CurrentFrameBlend;
    FCurrentFrame := FMasterObject.DirectCurrentFrame;
  end;
  if (FCurrentFrame < Member0011) and (FField0959 = -1) and (Member0011 <> Member0012) then
  begin
    if FMaxFrameBlend < 1 then
    begin
      FField0959 := FCurrentFrame;
      FStartFrame := FCurrentFrame;
      FEndFrame := Member0011;
    end
    else
    begin
      N := Member0011 - Member0012;
      if N >= FMaxFrameBlend then
        N := FMaxFrameBlend;
      if (N < FMinFrameBlend) or (FMinFrameBlend < 0) then
        M := N
      else
        M := FMinFrameBlend;
      FEndFrame := Sub_004A6E54(FCurrentFrame + N, FCurrentFrame, Member0011);
      D := FEndFrame - FCurrentFrame;
      if D < M then
      begin
        if not FField0211 and (D <= M * 0.5) then
          FField0959 := Member0012
        else
          FField0959 := FCurrentFrame - (M - D);
        FStartFrame := FField0959;
        FEndFrame := M + FField0959;
      end
      else
      begin
        FField0959 := FCurrentFrame;
        FStartFrame := FCurrentFrame;
      end;
    end;
    if FMasterObject.TagObject = Self then
    begin
      FMasterObject.CurrentFrameBlend := FField0959;
      FMasterObject.StartFrameBlend := FStartFrame;
      FMasterObject.EndFrameBlend := FEndFrame;
    end;
  end;
end;

{ 0x569EB0 }
procedure TXLODProxyActor.Sub_00569EB0;
var
  A, B, D: Integer;
begin
  if FMasterObject.TagObject = Self then
  begin
    FField0959 := FMasterObject.CurrentFrameBlend;
    FCurrentFrame := FMasterObject.DirectCurrentFrame;
  end;
  if (FField0959 = -1) and (Member0012 <> Member0011) then
  begin
    if FMaxFrameBlend < 1 then
    begin
      FField0959 := FCurrentFrame;
      FStartFrame := FCurrentFrame;
      FEndFrame := Member0011;
    end
    else
    begin
      D := Member0011 - Member0012;
      if D < FMaxFrameBlend then
        A := D
      else
        A := FMaxFrameBlend;
      if (A < FMinFrameBlend) or (FMinFrameBlend < 0) then
        B := A
      else
        B := FMinFrameBlend;
      FEndFrame := Sub_004A6E54(FCurrentFrame + A, FCurrentFrame, Member0011);
      D := FEndFrame - FCurrentFrame;
      if D < B then
      begin
        if not FField0211 and (D <= B * 0.5) then
          FField0959 := Member0012
        else
          FField0959 := FCurrentFrame - (B - D);
        FStartFrame := FField0959;
        FEndFrame := B + FField0959;
      end
      else
      begin
        FField0959 := FCurrentFrame;
        FStartFrame := FCurrentFrame;
      end;
    end;
    if FMasterObject.TagObject = Self then
    begin
      FMasterObject.CurrentFrameBlend := FField0959;
      FMasterObject.StartFrameBlend := FStartFrame;
      FMasterObject.EndFrameBlend := FEndFrame;
    end;
  end;
end;

{ 0x56A038 }
procedure TXLODProxyActor.Sub_0056A038(Position: Single);
begin
  if FLastFrame <> -1 then
    FLastFrame := FField0597 + Sub_004A6A5C((FField0589 - FField0597) * Position)
  else
  begin
    FCurrentFrame := Member0012 + Sub_004A6A5C((Member0011 - Member0012) * Position);
    Sub_00569C98;
  end;
end;

{ 0x56A0B0 }
procedure TXLODProxyActor.Sub_0056A0B0(Source: TXLODProxyActor);
begin
  Member0012 := Source.Member0012;
  Member0011 := Source.Member0011;
  FCurrentFrame := Source.FCurrentFrame;
  FFrameDelta := Source.FFrameDelta;
  FAnimationMode := Source.FAnimationMode;
  FField0959 := Source.FField0959;
  FStartFrame := Source.FStartFrame;
  FEndFrame := Source.FEndFrame;
  FIntervalFactor := Source.FIntervalFactor;
  FMaxFrameBlend := Source.FMaxFrameBlend;
  FMinFrameBlend := Source.FMinFrameBlend;
  FField0211 := Source.FField0211;
  FLastFrame := Source.FLastFrame;
  FField0597 := Source.FField0597;
  FField0589 := Source.FField0589;
end;

{ 0x56A168 }
procedure TXLODProxyActor.Sub_0056A168(Index: Integer; Blend: Boolean);
var
  X: TXAnimation;
  Group: Integer;
  Y, Old, A: TXLODActor;
begin
  if (Index >= 0) and (Index < FMasterObject.Animations.Count) then
  begin
    if FMasterObject.FLODLevel >= 0 then
    begin
      Group := FMasterObject.Animations.Sub_0055157C(Index).AAGroup;
      A := FMasterObject;
      if (Group <> A.FLODLevel) and (Cardinal(Group) < A.FLODLinks.Count) then
      begin
        Y := TXLODActor(A.FLODLinks.Sub_0089DF30(Group));
        if Y <> nil then
        begin
          Old := FMasterObject;
          FMasterObject := Y;
          FMasterObject.TagObject := Old.TagObject;
          Blend := False;
          FField0959 := -1;
          if not TXLODActorLibItem(FMasterObject.FLibItem).LODActorLoaded then
            TXLODActorLibItem(FMasterObject.FLibItem).LODActorLoaded := True;
          if FMasterObject.TagObject = Self then
          begin
            FMasterObject.AnimationMode := TActorAnimationMode(FAnimationMode);
            FMasterObject.CurrentFrameBlend := FField0959;
          end;
          if FMasterObject.GetActorCount - 1 < FLOD then
            FLOD := 0;
          if Assigned(FField0545) then
            FField0545(Self, Old);
        end;
      end;
    end;
    X := FMasterObject.Animations.Sub_0055157C(Index);
    if FField0211 and (FField0959 <> -1) then
    begin
      FField0597 := X.StartFrame;
      FField0589 := X.EndFrame;
      FLastFrame := X.StartFrame;
    end
    else
    begin
      if Blend then
        Sub_00569EB0;
      Member0012 := X.StartFrame;
      Member0011 := X.EndFrame;
      FCurrentFrame := X.StartFrame;
      Sub_00569C98;
    end;
    if FMasterObject.TagObject = Self then
    begin
      FMasterObject.DirectCurrentFrame := FCurrentFrame;
      FMasterObject.DirectStartFrame := Member0012;
      FMasterObject.DirectEndFrame := Member0011;
    end;
    Member0060 := Index;
  end;
end;

{ 0x56A364 }
function TXLODProxyActor.Sub_0056A364(Level: Integer): Boolean;
var
  X, Old: TXLODActor;
  Q: TXLODActorLibItem;
begin
  if (FMasterObject.FLODLevel >= 0) and (Level <> FMasterObject.FLODLevel) and
    (Cardinal(Level) < FMasterObject.FLODLinks.Count) then
  begin
    X := TXLODActor(FMasterObject.FLODLinks.Sub_0089DF30(Level));
    if X <> nil then
    begin
      Result := True;
      Old := FMasterObject;
      FMasterObject := X;
      FField0959 := -1;
      Q := TXLODActorLibItem(FMasterObject.FLibItem);
      if not Q.LODActorLoaded then
        Q.LODActorLoaded := True;
      if FMasterObject.TagObject = Self then
      begin
        FMasterObject.DirectStartFrame := Member0012;
        FMasterObject.DirectEndFrame := Member0011;
        FMasterObject.DirectCurrentFrame := FCurrentFrame;
        FMasterObject.CurrentFrameBlend := FField0959;
        FMasterObject.CurrentFrameDelta := FFrameDelta;
        FMasterObject.AnimationMode := TActorAnimationMode(FAnimationMode);
      end;
      if FMasterObject.GetActorCount - 1 < FLOD then
        FLOD := 0;
      if Assigned(FField0545) then
        FField0545(Self, Old);
    end
    else
      Result := False;
  end
  else
    Result := False;
end;

{ 0x56A49C }
procedure TXLODProxyActor.Sub_0056A49C(var FrameToBlend, BlendStart, BlendEnd: Integer);
var
  T: TXLODActor;
begin
  T := FMasterObject;
  if T.TagObject = Self then
  begin
    FrameToBlend := T.CurrentFrameBlend;
    BlendStart := T.StartFrameBlend;
    BlendEnd := T.EndFrameBlend;
  end
  else
  begin
    FrameToBlend := FField0959;
    BlendStart := FStartFrame;
    BlendEnd := FEndFrame;
  end;
end;

{ 0x56A4EC }
procedure TXLODProxyActor.Sub_0056A4EC(FrameToBlend, BlendStart, BlendEnd: Integer);
begin
  FField0959 := FrameToBlend;
  FStartFrame := BlendStart;
  FEndFrame := BlendEnd;
  if FMasterObject.TagObject <> Self then
    Exit;
  FMasterObject.CurrentFrameBlend := FrameToBlend;
  FMasterObject.StartFrameBlend := BlendStart;
  FMasterObject.EndFrameBlend := BlendEnd;
end;

{ 0x56A530 }
function TXLODProxyActor.Sub_0056A530: Integer;
var
  L: TXLODActor;
  N: Integer;
begin
  L := FMasterObject;
  case L.Reference of
    aarMorph:
      begin
        N := L.Sub_005657B0(FLOD, FField0627).Sub_004FB0C0;
        Result := N * FMasterObject.Sub_00565958(FLOD, FField0627).FFrameScale;
      end;
    aarTransform:
      Result := L.TransformationFrameList.Sub_004F8010;
    aarNone:
      Result := 0;
  else
    Result := 0;
  end;
end;

{ 0x56A5A0 }
function TXLODProxyActor.Sub_0056A5A0: AnsiString;
var
  L0: Integer;
begin
  L0 := Member0060;
  if (L0 >= 0) and (L0 < FMasterObject.Animations.Count) then
    Result := FMasterObject.Animations.Sub_0055157C(Member0060).Name
  else
    Result := '';
end;

{ 0x56A5F4 }
procedure TXLODProxyActor.Sub_0056A5F4(const AName: AnsiString);
begin
  Sub_00569C6C(AName, False);
end;

{ 0x56A5FC }
procedure TXLODProxyActor.Sub_0056A5FC(Index: Integer);
begin
  Sub_0056A168(Index, False);
end;

{ 0x56A604 }
function TXLODProxyActor.Sub_0056A604: Single;
begin
  Result := (FCurrentFrame - Member0012) / (Member0011 - Member0012);
end;

{ 0x56A63C }
procedure TXLODProxyActor.Sub_0056A63C(Position: Single);
var
  N: Integer;
begin
  N := Member0011 - Member0012;
  FCurrentFrame := Sub_004A698C(N * Position - 1) mod N + Member0012 + 1;
  FFrameDelta := 0;
end;

{ 0x56A690 }
procedure TXLODProxyActor.Sub_0056A690(const ProgressTime: TProgressTimes);
begin
  FProgressTimes := ProgressTime;
  FLastProgressTime := ProgressTime.newTime;
end;

{ 0x56A6B4 / 0x56A6E4: the unit's finalization and initialization only count the unit's init references. }

end.
