unit XTracerFX;

interface

uses OSWPersistentClasses, OSWGeometry, XMath, Classes, OSWMisc, OSWScene, OSWCollection, OSWSerializer, OSWTexture, OSWCadencer, OSWState;

type
  TXTracerFXMode = (tfxLineMode, tfxBillboardMode, tfxQuadMode); // @size $01
  TXTracerFXManager = class;
  TXTracerFXRenderer = class;
  TXTracerFX = class;
  TXTracerParticle = class;
  TXTracerFXLifePreset = class;
  TXTracerFXPoint = class;

  TXTracerRayCastFunction = procedure(const x, z: Single; var y: Single) of object;

  TXTracerFX = class(TOSWObjectPostEffect) // @size $1C
  public
    Particle: TXTracerParticle; // @offset $10
    SceneObject: TOSWBaseSceneObject; // @offset $14
    FReserved18: Cardinal; // @offset $18
    destructor Destroy; override; // @addr $884860
    function GetManager: TXTracerFXManager; // @addr $884BC0
    procedure SetManager(Value: TXTracerFXManager); // @addr $884BD0
    constructor Create(AOwner: TOSWCollection); override; // @addr $884810 @slot $1C
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $884890 @slot $34
    class function FriendlyDescription: AnsiString; override; // @addr $884894 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $8848BC @slot $20
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $8848E4 @slot $88
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $8848E8 @slot $48
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $884934 @slot $60
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $8849A0 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $884AAC @slot $6C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $884C08 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $884C50 @slot $14
  end;

  TXTracerFXPoint = class(TObject) // @size $48
  public
    Position: TAffineVector; // @offset $04
    Life: Single; // @offset $10
    PresetIndex: Integer; // @offset $14
    Rotation: Single; // @offset $18
    Direction: TAffineVector; // @offset $1C
    SegmentLength: Single; // @offset $28
    DrawPosition: TAffineVector; // @offset $2C
    DrawColor: TVector; // @offset $38
  end;

  TXTracerParticle = class(TObject) // @size $48
  public
    Manager: TXTracerFXManager; // @offset $04
    Effect: TXTracerFX; // @offset $08
    MaxPoints: Integer; // @offset $0C
    MinStep: Single; // @offset $10
    Points: TPersistentObjectList; // @offset $14
    Offset: TAffineVector; // @offset $18
    PhaseOffset: Single; // @offset $24
    MatOffset: Single; // @offset $28
    CameraDistance: Single; // @offset $2C
    Center: TAffineVector; // @offset $30
    procedure AddPoint(const Position: TAffineVector; Life: Single); // @addr $881B10
    procedure DoProgress(const Times: TProgressTimes); // @addr $881C40
    procedure CalcSortingFactor(var RCI: TRenderContextInfo; Renderer: TXTracerFXRenderer); // @addr $8820C8
    procedure Render(var RCI: TRenderContextInfo; Renderer: TXTracerFXRenderer); virtual; // @addr $8820E4 @slot $00
  public
    Frequency: Single; // @offset $3C
    MatScrollSpeed: Single; // @offset $40
    Dispersion: TXTracerFXLifePreset; // @offset $44
    constructor Create(AManager: TXTracerFXManager); virtual; // @addr $881A10 @slot $04
    destructor Destroy; override; // @addr $881AA0
    procedure FreeParticle; // @addr $881AE4
    procedure FreePoint(Point: TXTracerFXPoint); // @addr $881AF8
    function GetPoint: TXTracerFXPoint; // @unbound
  end;

  TXTracerFXLifePreset = class(TObject) // @size $30
  public
    Color: TVector; // @offset $04
    LifeTime: Single; // @offset $14
    MatTileLength: Single; // @offset $18
    TraceSize: Single; // @offset $1C
    WaveLength: Single; // @offset $20
    Amplitude: Single; // @offset $24
    ScaleRotation: Single; // @offset $28
    Rotation: Single; // @offset $2C
    constructor Create; virtual; // @addr $88443C @slot $00
    procedure Assign(Source: TXTracerFXLifePreset); // @addr $88448C
    procedure Clear; // @addr $884538
    procedure Disperse; // @addr $8844CC
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $884570
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $8846E0
  end;

  TXTracerFXManager = class(TOSWCadenceAbleComponent) // @size $F4
  public
    FProgressTimes: TProgressTimes; // @offset $30
    Cadencer: TOSWCadencer; // @offset $40
    PointPool: TPersistentObjectList; // @offset $44
    Particles: TPersistentObjectList; // @offset $48
    Presets: TPersistentObjectList; // @offset $4C
    SortedPoints: TPersistentObjectList; // @offset $50
    Renderer: TXTracerFXRenderer; // @offset $54
    FXRenderMode: TXTracerFXMode; // @offset $58
    RayCastFunction: TXTracerRayCastFunction; // @offset $60
    Material: TOSWMaterial; // @offset $68
    MatScrollSpeed: Single; // @offset $6C
    LineWidth: Single; // @offset $70
    Frequency: Single; // @offset $74
    MaxPoints: Integer; // @offset $78
    MinStep: Single; // @offset $7C
    Offset: TAffineVector; // @offset $80
    UpVector: TAffineVector; // @offset $8C
    UpVectorCameraFactor: Single; // @offset $98
    AutoDivide: Boolean; // @offset $9C
    RayCast: Boolean; // @offset $9D
    Repeatable: Boolean; // @offset $9E
    UseSorting: Boolean; // @offset $9F
    InternSorting: Boolean; // @offset $A0
    WriteZ: Boolean; // @offset $A1
    SmoothAlphaEndLength: Single; // @offset $A4
    SmoothAlphaStartLength: Single; // @offset $A8
    SmoothEndColor: TVector; // @offset $AC
    SmoothStartColor: TVector; // @offset $BC
    DispersionMatScrollSpeed: Single; // @offset $CC
    DispersionFrequency: Single; // @offset $D0
    DispersionLineWidth: Single; // @offset $D4
    DispersionOffset: TAffineVector; // @offset $D8
    DispersionPreset: TXTracerFXLifePreset; // @offset $E4
    DispersionPhaseOffset: Single; // @offset $E8
    DispersionMatOffset: Single; // @offset $EC
    LibManagerName: AnsiString; // @offset $F0
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $8830EC @slot $30
    destructor Destroy; override; // @addr $882DA4
    procedure SetCadencer(Value: TOSWCadencer); // @addr $883128
    procedure SetRenderer(Value: TXTracerFXRenderer); // @addr $883154
    function GetPresetByIndex(Index: Integer): TXTracerFXLifePreset; // @addr $883180
    function GetPresetsCount: Integer; // @addr $883194
    function GetMaterialName: AnsiString; // @addr $88319C
    procedure SetMaterialName(const Value: AnsiString); // @addr $8831B4
    function GetMaterialLibrary: TOSWMaterialLibrary; // @addr $8831C0
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $8831C8
    procedure SetUpVector(const Value: TAffineVector); // @addr $883060
    procedure SetUpVectorCameraFactor(Value: Single); // @addr $8830C8
    procedure CleanPresets; // @addr $883EBC
    function AddPreset(Index: Integer): TXTracerFXLifePreset; // @addr $883ED4
    procedure Clean; // @addr $883EA0
    procedure FreePoint(Point: TXTracerFXPoint); // @addr $8831D4
    procedure FreePoints(Points: TPersistentObjectList); // @addr $8831E0
    function GetPoint: TXTracerFXPoint; // @addr $8831F8
    function CreateParticle(Effect: TXTracerFX): TXTracerParticle; // @addr $883220
    procedure FreeParticle(Particle: TXTracerParticle); // @addr $88325C
    procedure SetupTracerFX(Effect: TXTracerFX); // @addr $883DC8
    procedure SetupTracerPartice(Particle: TXTracerParticle); // @addr $883DE4
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $883280
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $88388C
    procedure Assign(Source: TPersistent); override; // @addr $882E1C @slot $08
    constructor Create(AOwner: TComponent); override; // @addr $882C50 @slot $2C
    function GetParticleByIndex(Index: Integer): TXTracerParticle; // @unbound
    function GetParticlesCount: Integer; // @unbound
    procedure DeletePreset(Index: Integer); // @unbound
  end;

  TXTracerFXRenderer = class(TOSWBaseSceneObject) // @size $C8
  public
    Managers: TPersistentObjectList; // @offset $A0
    ViewRight: TAffineVector; // @offset $A4
    ViewUp: TAffineVector; // @offset $B0
    ViewNormal: TAffineVector; // @offset $BC
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $883FA4 @slot $90
    destructor Destroy; override; // @addr $883F6C
    procedure RegisterManager(Manager: TXTracerFXManager); // @addr $8843F8
    procedure UnregisterManager(Manager: TXTracerFXManager); // @addr $884430
    procedure UnregisterAll; // @addr $884404
    constructor Create(AOwner: TComponent); override; // @addr $883F14 @slot $2C
  end;

function GetOrCreateTracerFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TXTracerFX; // @addr $881908

function GetTracerFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TXTracerFX; // @addr $8819AC

const
  cDefColor: TVector = (1, 1, 1, 1); // @addr $8FAF60
  cTXTracerFXMode: array[TXTracerFXMode] of AnsiString = ('tfxLineMode', 'tfxBillboardMode', 'tfxQuadMode'); // @addr $8FAF70

implementation

uses XParticleFX, SysUtils, OSWOpenGL;


{ @routine $881908 GetOrCreateTracerFX }
function GetOrCreateTracerFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TXTracerFX;
var
  Effects: TOSWObjectEffects;
  Index: Integer;
begin
  Effects := Owner.Effects;
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TXTracerFX);
    if Index >= 0 then Result := TXTracerFX(Effects.GetItems(Index)) else Result := TXTracerFX.Create(Owner.Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TXTracerFX);
    if Index >= 0 then Result := Effects.GetItems(Index) as TXTracerFX
    else begin
      Result := TXTracerFX.Create(Owner.Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $881908 }

{ @routine $8819AC GetTracerFX }
function GetTracerFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TXTracerFX;
var
  Effects: TOSWObjectEffects;
  Index: Integer;
begin
  Effects := Owner.Effects;
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TXTracerFX);
    if Index >= 0 then Result := TXTracerFX(Effects.GetItems(Index)) else Result := nil;
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TXTracerFX);
    if Index >= 0 then Result := Effects.GetItems(Index) as TXTracerFX
    else Result := nil;
  end;
end;
{ @end $8819AC }

{ @routine $881A10 TXTracerParticle_Create }
constructor TXTracerParticle.Create(AManager: TXTracerFXManager);
begin
  Manager := AManager;
  Points := TPersistentObjectList.Create;
  Points.ReleaseStorageOnClear := False;
  Dispersion := TXTracerFXLifePreset.Create;
  MaxPoints := 20;
  MinStep := 1;
  Offset := NullVector;
  CameraDistance := 0;
  inherited Create;
end;
{ @end $881A10 }

{ @routine $881AA0 TXTracerParticle_Destroy }
destructor TXTracerParticle.Destroy;
begin
  if Assigned(Manager) then Manager.FreeParticle(Self);
  Points.CleanFree;
  Dispersion.Free;
  inherited Destroy;
end;
{ @end $881AA0 }

{ @routine $881AE4 TXTracerParticle_FreeParticle }
procedure TXTracerParticle.FreeParticle;
begin
  if Assigned(Effect) then
  begin
    Effect.Particle := nil;
    Effect := nil;
  end;
end;
{ @end $881AE4 }

{ @routine $881AF8 TXTracerParticle_FreePoint }
procedure TXTracerParticle.FreePoint(Point: TXTracerFXPoint);
begin
  if Assigned(Manager) then Manager.FreePoint(Point) else Point.Free;
end;
{ @end $881AF8 }

function TXTracerParticle.GetPoint: TXTracerFXPoint;
begin
  if Assigned(Manager) then Result := Manager.GetPoint
  else Result := TXTracerFXPoint.Create;
end;

{ @routine $881B10 TXTracerParticle_AddPoint }
procedure TXTracerParticle.AddPoint(const Position: TAffineVector; Life: Single);
var
  Point, Previous: TXTracerFXPoint;
begin
  Point := Manager.GetPoint;
  Point.Position := Position;
  Point.Life := Life;
  Point.PresetIndex := 0;
  Point.Rotation := Random * Dispersion.Rotation + (Random - 0.5) * Dispersion.ScaleRotation;
  Point.Direction := XVector;
  Point.SegmentLength := 0;
  if Points.Count > 0 then
  begin
    Previous := TXTracerFXPoint(Points.Last);
    Previous.Direction := VectorSubtract(Position, Previous.Position);
    Previous.SegmentLength := VectorLength(Previous.Direction);
    if Previous.SegmentLength = 0 then
      Previous.Direction := XVector
    else
      Previous.Direction := VectorScale(Previous.Direction, 1 / Previous.SegmentLength);
  end;
  Points.Add(Point);
end;
{ @end $881B10 }

{ @routine $881C40 TXTracerParticle_DoProgress }
procedure TXTracerParticle.DoProgress(const Times: TProgressTimes);
var
  Segments, I: Integer;
  Position, StepPosition: TAffineVector;
  NewSegmentLength, OldSegmentLength, TileLength: Single;
  LastPoint, PreviousPoint, Point: TXTracerFXPoint;
  Preset: TXTracerFXLifePreset;
begin
  PhaseOffset := Frac(Times.DeltaTime * Frequency + PhaseOffset);
  MatOffset := Frac(Times.DeltaTime * MatScrollSpeed + MatOffset);
  if Assigned(Effect) then
  begin
    if Manager.Presets.Count = 0 then
    begin
      Manager.FreePoints(Points);
      Exit;
    end;
    Position := VectorAdd(AffineVectorMake(Effect.SceneObject.GetAbsolutePosition), Offset);
    if Points.Count > 1 then
    begin
      PreviousPoint := TXTracerFXPoint(Points.List^[Points.Count - 2]);
      LastPoint := TXTracerFXPoint(Points.List^[Points.Count - 1]);
      OldSegmentLength := VectorDistance(LastPoint.Position, PreviousPoint.Position);
      PreviousPoint.Direction := VectorSubtract(Position, PreviousPoint.Position);
      NewSegmentLength := VectorLength(PreviousPoint.Direction);
      PreviousPoint.SegmentLength := NewSegmentLength;
      if NewSegmentLength = 0 then PreviousPoint.Direction := XVector
      else PreviousPoint.Direction := VectorScale(PreviousPoint.Direction, 1 / NewSegmentLength);
      TileLength := TXTracerFXLifePreset(Manager.Presets[0]).MatTileLength;
      if TileLength <> 0 then MatOffset := MatOffset - (NewSegmentLength - OldSegmentLength) / TileLength;
      TileLength := TXTracerFXLifePreset(Manager.Presets[0]).WaveLength;
      if TileLength <> 0 then PhaseOffset := PhaseOffset - (NewSegmentLength - OldSegmentLength) / TileLength;
      if NewSegmentLength > MinStep then
      begin
        if Manager.AutoDivide then
        begin
          LastPoint.Position := VectorAdd(PreviousPoint.Position, VectorScale(PreviousPoint.Direction, MinStep));
          LastPoint.Life := PreviousPoint.Life;
          StepPosition := LastPoint.Position;
          TileLength := PreviousPoint.Life;
          Segments := OSWGeometry.Trunc(NewSegmentLength / MinStep);
          for I := 0 to Segments - 1 do
            AddPoint(VectorLerp(StepPosition, Position, (I + 1) / Segments),
              OSWGeometry.Lerp(TileLength, 0, I / Segments));
        end
        else
        begin
          LastPoint.Position := Position;
          LastPoint.Life := 0;
          AddPoint(Position, 0);
        end;
      end
      else
      begin
        LastPoint.Position := Position;
        LastPoint.Life := 0;
      end;
    end
    else if Points.Count <= 1 then
      AddPoint(Position, 0);
  end
  else if (Points.Count <= 1) or (Manager.Presets.Count = 0) then
  begin
    Free;
    Exit;
  end;

  for I := Points.Count - MaxPoints - 1 downto 0 do
  begin
    Point := TXTracerFXPoint(Points.List^[I]);
    FreePoint(Point);
    Points.Delete(I);
  end;

  Center := NullVector;
  for I := Points.Count - 1 downto 0 do
  begin
    Point := TXTracerFXPoint(Points.List^[I]);
    Preset := TXTracerFXLifePreset(Manager.Presets.List^[Point.PresetIndex mod Manager.Presets.Count]);
    if Preset.LifeTime > 0 then
      Point.Life := Times.DeltaTime / (Preset.LifeTime + Dispersion.LifeTime) + Point.Life
    else
      Point.Life := 1.00001;
    if Point.Life > 1 then
    begin
      Point.PresetIndex := (Point.PresetIndex + 1) mod Manager.Presets.Count;
      if Point.PresetIndex = 0 then
        if not Manager.Repeatable or not Assigned(Effect) then
        begin
          FreePoint(Point);
          Points.Delete(I);
          Continue;
        end;
      Point.Life := 0;
    end;
    Center := VectorAdd(Center, Point.Position);
  end;
  if Points.Count > 0 then ScaleVector(Center, 1 / Points.Count);
end;
{ @end $881C40 }

{ @routine $8820C8 TXTracerParticle_CalcSortingFactor }
procedure TXTracerParticle.CalcSortingFactor(var RCI: TRenderContextInfo; Renderer: TXTracerFXRenderer);
begin
  CameraDistance := VectorDistance(Center, PVector3f(@RCI.CameraPosition)^);
end;
{ @end $8820C8 }

{ @routine $8820E4 TXTracerParticle_Render }
procedure TXTracerParticle.Render(var RCI: TRenderContextInfo; Renderer: TXTracerFXRenderer);
var
  I, J: Integer;
  Point, Nearest: TXTracerFXPoint;
  First, Second: TXTracerFXLifePreset;
  Count: Integer;
  Color, EndColor: TVector;
  A, B, C, D: TAffineVector;
  TowardCamera, Previous, Tangent, Side, Position: TAffineVector;
  Distance, TotalDistance, Factor, VCoord, Phase: Single;
  ForwardSide: Boolean;
  Sorted: TPersistentObjectList;
  M: TMatrix;
  OldColor: TVector;
  Normal: TAffineVector;
  UnreferencedColor: array[0..15] of Byte;
begin
  Count := Manager.Presets.Count;
  if (Points.Count > 1) and (Count > 0) then
  begin
    TotalDistance := 0;
    for I := 0 to Points.Count - 2 do
      TotalDistance := VectorDistance(TXTracerFXPoint(Points.List^[I]).Position,
        TXTracerFXPoint(Points.List^[I + 1]).Position) + TotalDistance;
    if TotalDistance <= 0 then Exit;
    glGetFloatv($B00, @OldColor);
    glGetFloatv($B02, @Normal);
    case Manager.FXRenderMode of
      tfxBillboardMode: glBegin(5);
      tfxLineMode: glBegin(3);
      tfxQuadMode: glBegin(4);
    end;
    Distance := 0;
    VCoord := MatOffset;
    Phase := PhaseOffset * 2 * Pi;
    Previous := VectorDirection(TXTracerFXPoint(Points.Last).Position,
      TXTracerFXPoint(Points.List^[Points.Count - 2]).Position);
    ForwardSide := True;
    for I := Points.Count - 1 downto 0 do
    begin
      Point := TXTracerFXPoint(Points.List^[I]);
      First := Manager.GetPresetByIndex(Point.PresetIndex mod Count);
      Second := Manager.GetPresetByIndex((Point.PresetIndex + 1) mod Count);
      Distance := Distance + Point.SegmentLength;
      TowardCamera := VectorDirection(Point.Position, PVector3f(@RCI.CameraPosition)^);
      TowardCamera := VectorNormalize(VectorLerp(Manager.UpVector, TowardCamera, Manager.UpVectorCameraFactor));
      if I > 0 then
      begin
        Tangent := Point.Direction;
        if (VectorNorm(Tangent) > 0) and (VectorNorm(Previous) > 0) and
           ((VectorDotProduct(Tangent, Previous) > 0) xor ForwardSide) then ForwardSide := not ForwardSide;
        Previous := Tangent;
      end;
      if ForwardSide then Side := VectorCrossProduct(TowardCamera, Tangent)
      else Side := VectorCrossProduct(Tangent, TowardCamera);
      Factor := Dispersion.WaveLength + OSWGeometry.Lerp(First.WaveLength, Second.WaveLength, Point.Life);
      if Factor <> 0 then
      begin
        Phase := (2 * Pi) * Point.SegmentLength / Factor + Phase;
        Position := VectorAdd(Point.Position, VectorScale(Side, Sin(Pi * (Distance / TotalDistance)) * Cos(Phase) *
          (Dispersion.Amplitude + OSWGeometry.Lerp(First.Amplitude, Second.Amplitude, Point.Life))));
      end
      else Position := Point.Position;
      Color := VectorAdd(Dispersion.Color, VectorLerp(First.Color, Second.Color, Point.Life));
      if Distance < Manager.SmoothAlphaEndLength then
      begin
        Factor := Distance / Manager.SmoothAlphaEndLength;
        EndColor := VectorLerp(Color, Manager.SmoothEndColor, Manager.SmoothEndColor[3]);
        Color := VectorLerp(Color, EndColor, Factor);
        Color[3] := Factor;
      end;
      if TotalDistance - Manager.SmoothAlphaStartLength < Distance then
      begin
        Factor := (TotalDistance - Distance) / Manager.SmoothAlphaStartLength;
        EndColor := VectorLerp(Color, Manager.SmoothStartColor, Manager.SmoothStartColor[3]);
        Color := VectorLerp(Color, EndColor, Factor);
        Color[3] := Factor;
      end;
      case Manager.FXRenderMode of
        tfxBillboardMode:
          begin
            glColor4fv(@Color);
            glNormal3fv(@TowardCamera);
            ScaleVector(Side, Dispersion.TraceSize + OSWGeometry.Lerp(First.TraceSize, Second.TraceSize, Point.Life));
            A := VectorAdd(Position, Side);
            B := VectorSubtract(Position, Side);
            Factor := Dispersion.MatTileLength + OSWGeometry.Lerp(First.MatTileLength, Second.MatTileLength, Point.Life);
            if Factor <> 0 then VCoord := Point.SegmentLength / Factor + VCoord;
            if Manager.RayCast and Assigned(Manager.RayCastFunction) then
            begin
              Manager.RayCastFunction(A[0], A[2], A[1]);
              Manager.RayCastFunction(B[0], B[2], B[1]);
            end;
            glTexCoord2f(0, VCoord);
            glVertex3fv(@A);
            glTexCoord2f(1, VCoord);
            glVertex3fv(@B);
          end;
        tfxLineMode:
          begin
            glColor4fv(@Color);
            if Manager.RayCast and Assigned(Manager.RayCastFunction) then
              Manager.RayCastFunction(Position[0], Position[2], Position[1]);
            glVertex3fv(@Position);
          end;
        tfxQuadMode:
          begin
            Point.DrawPosition := Position;
            Point.DrawColor := Color;
          end;
      end;
    end;
    if Manager.FXRenderMode = tfxQuadMode then
    begin
      if Manager.InternSorting then
      begin
        Sorted := Manager.SortedPoints;
        Sorted.Clear;
        Sorted.AddObjects(Points);
        for I := 0 to Sorted.Count - 1 do
        begin
          Nearest := TXTracerFXPoint(Sorted.List^[I]);
          Distance := VectorDistance2(Nearest.Position, PVector3f(@RCI.CameraPosition)^);
          for J := I + 1 to Sorted.Count - 2 do
          begin
            Point := TXTracerFXPoint(Sorted.List^[J]);
            Factor := VectorDistance2(Point.Position, PVector3f(@RCI.CameraPosition)^);
            if Factor < Distance then
            begin
              Nearest := Point;
              Distance := Factor;
              Sorted.Exchange(I, J);
            end;
          end;
        end;
      end
      else Sorted := Points;
      for I := Sorted.Count - 1 downto 0 do
      begin
        Point := TXTracerFXPoint(Sorted.Get(I));
        First := Manager.GetPresetByIndex(Point.PresetIndex mod Count);
        Second := Manager.GetPresetByIndex((Point.PresetIndex + 1) mod Count);
        Side := Renderer.ViewRight;
        Tangent := Renderer.ViewUp;
        ScaleVector(Side, (Dispersion.TraceSize + OSWGeometry.Lerp(First.TraceSize, Second.TraceSize, Point.Life)) * 0.5);
        ScaleVector(Tangent, (Dispersion.TraceSize + OSWGeometry.Lerp(First.TraceSize, Second.TraceSize, Point.Life)) * 0.5);
        Factor := OSWGeometry.Lerp(First.Rotation, Second.Rotation, Point.Life)
          + OSWGeometry.Lerp(First.ScaleRotation, Second.ScaleRotation, Point.Life) * Point.Rotation;
        M := CreateRotationMatrix(Renderer.ViewNormal, Factor);
        Side := VectorTransform(Side, M);
        Tangent := VectorTransform(Tangent, M);
        A := VectorSubtract(Point.DrawPosition, Side);
        A := VectorSubtract(A, Tangent);
        B := VectorSubtract(Point.DrawPosition, Side);
        B := VectorAdd(B, Tangent);
        C := VectorAdd(Point.DrawPosition, Side);
        C := VectorAdd(C, Tangent);
        D := VectorAdd(Point.DrawPosition, Side);
        D := VectorSubtract(D, Tangent);
        glColor4fv(@Point.DrawColor);
        glTexCoord2f(0, 0);
        glVertex3fv(@A);
        glTexCoord2f(1, 0);
        glVertex3fv(@B);
        glTexCoord2f(1, 1);
        glVertex3fv(@C);
        glTexCoord2f(0, 0);
        glVertex3fv(@A);
        glTexCoord2f(1, 1);
        glVertex3fv(@C);
        glTexCoord2f(0, 1);
        glVertex3fv(@D);
      end;
    end;
    glEnd;
    glNormal3fv(@Normal);
    glColor4fv(@OldColor);
  end;
end;
{ @end $8820E4 }

{ @routine $882C50 TXTracerFXManager_Create }
constructor TXTracerFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Material := TOSWMaterial.Create(nil);
  DispersionPreset := TXTracerFXLifePreset.Create;
  DispersionPreset.Clear;
  PointPool := TPersistentObjectList.Create;
  PointPool.ReleaseStorageOnClear := False;
  PointPool.SetCapacity(256);
  Particles := TPersistentObjectList.Create;
  Presets := TPersistentObjectList.Create;
  SortedPoints := TPersistentObjectList.Create;
  SortedPoints.ReleaseStorageOnClear := False;
  MaxPoints := 20;
  MinStep := 1;
  MatScrollSpeed := 0;
  Frequency := 0;
  LineWidth := 1;
  Offset := NullVector;
  UpVector := YVector;
  UpVectorCameraFactor := 0;
  RayCast := False;
  UseSorting := False;
  InternSorting := False;
  WriteZ := False;
  AutoDivide := False;
  LibManagerName := '';
end;
{ @end $882C50 }

{ @routine $882DA4 TXTracerFXManager_Destroy }
destructor TXTracerFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  Clean;
  CleanPresets;
  PointPool.CleanFree;
  Particles.Free;
  Material.Free;
  Presets.CleanFree;
  DispersionPreset.Free;
  SortedPoints.Free;
  inherited Destroy;
end;
{ @end $882DA4 }

{ @routine $882E1C TXTracerFXManager_Assign }
procedure TXTracerFXManager.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXTracerFXManager then
  begin
    SetCadencer(TXTracerFXManager(Source).Cadencer);
    SetRenderer(TXTracerFXManager(Source).Renderer);
    RayCastFunction := TXTracerFXManager(Source).RayCastFunction;
    Clean;
    CleanPresets;
    for I := 0 to TXTracerFXManager(Source).GetPresetsCount - 1 do AddPreset(-1).Assign(TXTracerFXManager(Source).GetPresetByIndex(I));
    FXRenderMode := TXTracerFXManager(Source).FXRenderMode;
    SetMaterialLibrary(TXTracerFXManager(Source).GetMaterialLibrary);
    SetMaterialName(TXTracerFXManager(Source).GetMaterialName);
    MatScrollSpeed := TXTracerFXManager(Source).MatScrollSpeed;
    Frequency := TXTracerFXManager(Source).Frequency;
    MaxPoints := TXTracerFXManager(Source).MaxPoints;
    MinStep := TXTracerFXManager(Source).MinStep;
    Offset := TXTracerFXManager(Source).Offset;
    AutoDivide := TXTracerFXManager(Source).AutoDivide;
    SetUpVector(TXTracerFXManager(Source).UpVector);
    SetUpVectorCameraFactor(TXTracerFXManager(Source).UpVectorCameraFactor);
    RayCast := TXTracerFXManager(Source).RayCast;
    Repeatable := TXTracerFXManager(Source).Repeatable;
    UseSorting := TXTracerFXManager(Source).UseSorting;
    InternSorting := TXTracerFXManager(Source).InternSorting;
    WriteZ := TXTracerFXManager(Source).WriteZ;
    LineWidth := TXTracerFXManager(Source).LineWidth;
    SmoothAlphaStartLength := TXTracerFXManager(Source).SmoothAlphaStartLength;
    SmoothAlphaEndLength := TXTracerFXManager(Source).SmoothAlphaEndLength;
    SmoothStartColor := TXTracerFXManager(Source).SmoothStartColor;
    SmoothEndColor := TXTracerFXManager(Source).SmoothEndColor;
    DispersionLineWidth := TXTracerFXManager(Source).DispersionLineWidth;
    DispersionMatScrollSpeed := TXTracerFXManager(Source).DispersionMatScrollSpeed;
    DispersionFrequency := TXTracerFXManager(Source).DispersionFrequency;
    DispersionOffset := TXTracerFXManager(Source).DispersionOffset;
    DispersionPhaseOffset := TXTracerFXManager(Source).DispersionPhaseOffset;
    DispersionMatOffset := TXTracerFXManager(Source).DispersionMatOffset;
    LibManagerName := TXTracerFXManager(Source).LibManagerName;
  end;
end;
{ @end $882E1C }

{ @routine $883060 TXTracerFXManager_SetUpVector }
procedure TXTracerFXManager.SetUpVector(const Value: TAffineVector);
begin
  if VectorEqualsEpsilon(Value, NullVector) then UpVector := YVector
  else UpVector := VectorNormalize(Value);
end;
{ @end $883060 }

{ @routine $8830C8 TXTracerFXManager_SetUpVectorCameraFactor }
procedure TXTracerFXManager.SetUpVectorCameraFactor(Value: Single);
begin
  UpVectorCameraFactor := ClampValue(Value, 0, 1);
end;
{ @end $8830C8 }

{ @routine $8830EC TXTracerFXManager_DoProgress }
procedure TXTracerFXManager.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  FProgressTimes := Times;
  for I := Particles.Count - 1 downto 0 do TXTracerParticle(Particles.List^[I]).DoProgress(Times);
end;
{ @end $8830EC }

{ @routine $883128 TXTracerFXManager_SetCadencer }
procedure TXTracerFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> Cadencer then
  begin
    if Assigned(Cadencer) then Cadencer.Unsubscribe(Self);
    Cadencer := Value;
    if Assigned(Cadencer) then Cadencer.Subscribe(Self);
  end;
end;
{ @end $883128 }

{ @routine $883154 TXTracerFXManager_SetRenderer }
procedure TXTracerFXManager.SetRenderer(Value: TXTracerFXRenderer);
begin
  if Value <> Renderer then
  begin
    if Assigned(Renderer) then Renderer.UnregisterManager(Self);
    Renderer := Value;
    if Assigned(Renderer) then Renderer.RegisterManager(Self);
  end;
end;
{ @end $883154 }

{ @routine $883180 TXTracerFXManager_GetPresetByIndex }
function TXTracerFXManager.GetPresetByIndex(Index: Integer): TXTracerFXLifePreset;
begin
  Result := TXTracerFXLifePreset(Presets[Index]);
end;
{ @end $883180 }

{ @routine $883194 TXTracerFXManager_GetPresetsCount }
function TXTracerFXManager.GetPresetsCount: Integer;
begin
  Result := Presets.Count;
end;
{ @end $883194 }

function TXTracerFXManager.GetParticleByIndex(Index: Integer): TXTracerParticle;
begin
  Result := TXTracerParticle(Particles.Get(Index));
end;

function TXTracerFXManager.GetParticlesCount: Integer;
begin
  Result := Particles.Count;
end;

{ @routine $88319C TXTracerFXManager_GetMaterialName }
function TXTracerFXManager.GetMaterialName: AnsiString;
begin
  Result := Material.LibMaterialName;
end;
{ @end $88319C }

{ @routine $8831B4 TXTracerFXManager_SetMaterialName }
procedure TXTracerFXManager.SetMaterialName(const Value: AnsiString);
begin
  Material.SetLibMaterialName(Value);
end;
{ @end $8831B4 }

{ @routine $8831C0 TXTracerFXManager_GetMaterialLibrary }
function TXTracerFXManager.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  Result := Material.MaterialLibrary;
end;
{ @end $8831C0 }

{ @routine $8831C8 TXTracerFXManager_SetMaterialLibrary }
procedure TXTracerFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  Material.SetMaterialLibrary(Value);
end;
{ @end $8831C8 }

{ @routine $8831D4 TXTracerFXManager_FreePoint }
procedure TXTracerFXManager.FreePoint(Point: TXTracerFXPoint);
begin
  PointPool.Push(Point);
end;
{ @end $8831D4 }

{ @routine $8831E0 TXTracerFXManager_FreePoints }
procedure TXTracerFXManager.FreePoints(Points: TPersistentObjectList);
begin
  PointPool.AddObjects(Points);
  Points.Clear;
end;
{ @end $8831E0 }

{ @routine $8831F8 TXTracerFXManager_GetPoint }
function TXTracerFXManager.GetPoint: TXTracerFXPoint;
begin
  if PointPool.Count = 0 then Result := TXTracerFXPoint.Create
  else Result := TXTracerFXPoint(PointPool.Pop);
end;
{ @end $8831F8 }

{ @routine $883220 TXTracerFXManager_CreateParticle }
function TXTracerFXManager.CreateParticle(Effect: TXTracerFX): TXTracerParticle;
begin
  if Assigned(Effect) then
  begin
    Result := TXTracerParticle.Create(Self);
    Result.Effect := Effect;
    Particles.Push(Result);
    SetupTracerPartice(Result);
  end
  else
  begin
    Result := nil;
  end;
end;
{ @end $883220 }

{ @routine $88325C TXTracerFXManager_FreeParticle }
procedure TXTracerFXManager.FreeParticle(Particle: TXTracerParticle);
begin
  Particle.FreeParticle;
  FreePoints(Particle.Points);
  Particles.Remove(Particle);
end;
{ @end $88325C }

{ @routine $883280 TXTracerFXManager_LoadFromStruct }
function TXTracerFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
begin
  Result := False;
  if Assigned(Node) then
  begin
    CleanPresets;
    FXRenderMode := TXTracerFXMode(GetEnumByName(cTXTracerFXMode, Node.ReadAsString('FXRenderMode', ''), Ord(tfxLineMode)));
    SetMaterialName(Node.ReadAsString('MaterialName', ''));
    MatScrollSpeed := Node.ReadAsSingle('MatScrollSpeed', 0);
    LineWidth := Node.ReadAsSingle('LineWidth', 1);
    Frequency := Node.ReadAsSingle('Frequency', 0);
    MaxPoints := Node.ReadAsInteger('MaxPoints', 20);
    MinStep := Node.ReadAsSingle('MinStep', 1);
    Offset := Node.ReadAsAffineVector('Offset', NullVector, 3);
    SetUpVector(Node.ReadAsAffineVector('UpVector', YVector, 3));
    SetUpVectorCameraFactor(Node.ReadAsSingle('UpVectorCameraFactor', 0));
    RayCast := Node.ReadAsBoolean('RayCast', False);
    Repeatable := Node.ReadAsBoolean('Repeatable', False);
    UseSorting := Node.ReadAsBoolean('UseSorting', False);
    InternSorting := Node.ReadAsBoolean('InternSorting', False);
    WriteZ := Node.ReadAsBoolean('WriteZ', False);
    AutoDivide := Node.ReadAsBoolean('AutoDivide', False);
    SmoothEndColor := Node.ReadAsColor('SmoothEndColor', NullHmgVector, 4);
    SmoothStartColor := Node.ReadAsColor('SmoothStartColor', NullHmgVector, 4);
    SmoothAlphaStartLength := Node.ReadAsSingle('SmoothAlphaStartLength', 0);
    SmoothAlphaEndLength := Node.ReadAsSingle('SmoothAlphaEndLength', 0);
    DispersionMatScrollSpeed := Node.ReadAsSingle('DispersionMatScrollSpeed', 0);
    DispersionFrequency := Node.ReadAsSingle('DispersionFrequency', 0);
    DispersionLineWidth := Node.ReadAsSingle('DispersionLineWidth', 0);
    DispersionOffset := Node.ReadAsAffineVector('DispersionOffset', NullVector, 3);
    DispersionPreset.LoadFromStruct(Node.GetChild('DispersionPresset'));
    DispersionPhaseOffset := Node.ReadAsSingle('DispersionPhaseOffset', 0);
    DispersionMatOffset := Node.ReadAsSingle('DispersionMatOffset', 0);
    Node := Node.GetChild('Presets');
    if Assigned(Node) then
      for I := 0 to Node.GetCount - 1 do AddPreset(-1).LoadFromStruct(Node.GetChildByIndex(I));
    Result := True;
  end;
end;
{ @end $883280 }

{ @routine $88388C TXTracerFXManager_SaveToStruct }
function TXTracerFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Node.WriteAsString('FXRenderMode', cTXTracerFXMode[FXRenderMode]);
    Node.WriteAsString('MaterialName', GetMaterialName);
    Node.WriteAsSingle('MatScrollSpeed', MatScrollSpeed);
    Node.WriteAsSingle('Frequency', Frequency);
    Node.WriteAsSingle('LineWidth', LineWidth);
    Node.WriteAsInteger('MaxPoints', MaxPoints);
    Node.WriteAsSingle('MinStep', MinStep);
    Node.WriteAsAffineVector('Offset', Offset, 3);
    Node.WriteAsAffineVector('UpVector', UpVector, 3);
    Node.WriteAsSingle('UpVectorCameraFactor', UpVectorCameraFactor);
    Node.WriteAsBoolean('RayCast', RayCast);
    Node.WriteAsBoolean('Repeatable', Repeatable);
    Node.WriteAsBoolean('UseSorting', UseSorting);
    Node.WriteAsBoolean('InternSorting', InternSorting);
    Node.WriteAsBoolean('WriteZ', WriteZ);
    Node.WriteAsBoolean('AutoDivide', AutoDivide);
    Node.WriteAsSingle('SmoothAlphaStartLength', SmoothAlphaStartLength);
    Node.WriteAsSingle('SmoothAlphaEndLength', SmoothAlphaEndLength);
    Node.WriteAsColor('SmoothEndColor', SmoothEndColor, 4);
    Node.WriteAsColor('SmoothStartColor', SmoothStartColor, 4);
    Node.WriteAsSingle('DispersionMatScrollSpeed', DispersionMatScrollSpeed);
    Node.WriteAsSingle('DispersionFrequency', DispersionFrequency);
    Node.WriteAsSingle('DispersionLineWidth', DispersionLineWidth);
    Node.WriteAsAffineVector('DispersionOffset', DispersionOffset, 3);
    DispersionPreset.SaveToStruct(Node.AddChild('DispersionPresset'));
    Node.WriteAsSingle('DispersionPhaseOffset', DispersionPhaseOffset);
    Node.WriteAsSingle('DispersionMatOffset', DispersionMatOffset);
    Node := Node.AddChild('Presets');
    for I := 0 to Presets.Count - 1 do GetPresetByIndex(I).SaveToStruct(Node.AddChild('*'));
    Result := True;
  end;
end;
{ @end $88388C }

{ @routine $883DC8 TXTracerFXManager_SetupTracerFX }
procedure TXTracerFXManager.SetupTracerFX(Effect: TXTracerFX);
begin
  Effect.SetManager(Self);
  SetupTracerPartice(Effect.Particle);
end;
{ @end $883DC8 }

{ @routine $883DE4 TXTracerFXManager_SetupTracerPartice }
procedure TXTracerFXManager.SetupTracerPartice(Particle: TXTracerParticle);
begin
  if Assigned(Particle) then
  begin
    Particle.MaxPoints := MaxPoints;
    Particle.MinStep := MinStep;
    Particle.Offset := VectorAdd(Offset, VectorScale(DispersionOffset, Random));
    Particle.MatScrollSpeed := MatScrollSpeed + Random * DispersionMatScrollSpeed;
    Particle.Frequency := Frequency + Random * DispersionFrequency;
    Particle.PhaseOffset := Random * DispersionPhaseOffset;
    Particle.MatOffset := Random * DispersionMatOffset;
    Particle.Dispersion.Assign(DispersionPreset);
    Particle.Dispersion.Disperse;
  end;
end;
{ @end $883DE4 }

{ @routine $883EA0 TXTracerFXManager_Clean }
procedure TXTracerFXManager.Clean;
begin
  while Particles.Count > 0 do TObject(Particles.List^[0]).Free;
end;
{ @end $883EA0 }

{ @routine $883EBC TXTracerFXManager_CleanPresets }
procedure TXTracerFXManager.CleanPresets;
begin
  Presets.Clean;
  DispersionPreset.Clear;
end;
{ @end $883EBC }

{ @routine $883ED4 TXTracerFXManager_AddPreset }
function TXTracerFXManager.AddPreset(Index: Integer): TXTracerFXLifePreset;
begin
  Result := TXTracerFXLifePreset.Create;
  if (Index < 0) or (Index >= Presets.Count) then Presets.Add(Result)
  else Presets.Insert(Index, Result);
end;
{ @end $883ED4 }

procedure TXTracerFXManager.DeletePreset(Index: Integer);
begin
  Presets.Delete(Index);
end;

{ @routine $883F14 TXTracerFXRenderer_Create }
constructor TXTracerFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  Managers := TPersistentObjectList.Create;
end;
{ @end $883F14 }

{ @routine $883F6C TXTracerFXRenderer_Destroy }
destructor TXTracerFXRenderer.Destroy;
begin
  UnregisterAll;
  Managers.Free;
  inherited Destroy;
end;
{ @end $883F6C }

{ @routine $883FA4 TXTracerFXRenderer_BuildList }
procedure TXTracerFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  CurrentDepthWrite: Boolean;
  Manager: TXTracerFXManager;
  Particles, Sorted: TPersistentObjectList;
  Particle, Next: TXTracerParticle;
  I, J: Integer;
  LineWidth: Single;
  Source: TBlendFunction;
  Destination: TDstBlendFunction;
  DepthWrite, AlphaTestEnabled, Blending, LightingEnabled: Boolean;
  Color: TVector;
begin
  DepthWrite := RCI.States.DepthWriteMask;
  AlphaTestEnabled := stAlphaTest in RCI.States.EnabledStates;
  Blending := stBlend in RCI.States.EnabledStates;
  Source := RCI.States.BlendSourceAlpha;
  Destination := RCI.States.BlendDestinationAlpha;
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  LineWidth := RCI.States.LineWidth;
  glGetFloatv($B00, @Color);
  for I := 0 to 2 do
  begin
    ViewRight[I] := RCI.ViewMatrix^[I][0];
    ViewUp[I] := RCI.ViewMatrix^[I][1];
  end;
  ViewNormal := VectorCrossProduct(ViewRight, ViewUp);
  Sorted := TPersistentObjectList.Create;
  glMatrixMode($1700);
  glPushMatrix;
  glLoadMatrixf(@RCI.ViewMatrix^);
  CurrentDepthWrite := RCI.States.DepthWriteMask;
  for I := Managers.Count - 1 downto 0 do
  begin
    Manager := TXTracerFXManager(Managers.List^[I]);
    Particles := Manager.Particles;
    if Manager.UseSorting then
      for J := Particles.Count - 1 downto 0 do
      begin
        Next := TXTracerParticle(Particles.List^[J]);
        Next.CalcSortingFactor(RCI, Self);
        Sorted.Push(Next);
      end
    else
    begin
      if Manager.WriteZ <> CurrentDepthWrite then
      begin
        CurrentDepthWrite := Manager.WriteZ;
        RCI.States.SetDepthWriteMask(CurrentDepthWrite);
      end;
      if Manager.FXRenderMode in [tfxBillboardMode, tfxQuadMode] then
      begin
        Manager.Material.Apply(RCI);
        for J := Particles.Count - 1 downto 0 do
          TXTracerParticle(Particles.List^[J]).Render(RCI, Self);
        Manager.Material.UnApply(RCI);
      end
      else
      begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        RCI.States.UnSetGLState(stLighting);
        RCI.States.SetLineWidth(Manager.LineWidth + Random * Manager.DispersionLineWidth);
        for J := Particles.Count - 1 downto 0 do
          TXTracerParticle(Particles.List^[J]).Render(RCI, Self);
      end;
    end;
  end;
  for I := 0 to Sorted.Count - 2 do
  begin
    Particle := TXTracerParticle(Sorted.List^[I]);
    for J := I + 1 to Sorted.Count - 1 do
    begin
      Next := TXTracerParticle(Sorted.List^[J]);
      if Particle.CameraDistance > Next.CameraDistance then
      begin
        Sorted.Exchange(I, J);
        Particle := Next;
      end;
    end;
  end;
  for I := 0 to Sorted.Count - 1 do
  begin
    Particle := TXTracerParticle(Sorted.Get(I));
    if Particle.Manager.WriteZ <> CurrentDepthWrite then
    begin
      CurrentDepthWrite := Particle.Manager.WriteZ;
      RCI.States.SetDepthWriteMask(CurrentDepthWrite);
    end;
    if Particle.Manager.FXRenderMode in [tfxBillboardMode, tfxQuadMode] then
    begin
      Particle.Manager.Material.Apply(RCI);
      Particle.Render(RCI, Self);
      Particle.Manager.Material.UnApply(RCI);
    end
    else
    begin
      RCI.States.SetGLState(stBlend);
      RCI.States.SetGLState(stAlphaTest);
      RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      RCI.States.UnSetGLState(stLighting);
      RCI.States.SetLineWidth(Particle.Manager.LineWidth + Random * Particle.Manager.DispersionLineWidth);
      Particle.Render(RCI, Self);
    end;
  end;
  glPopMatrix;
  Sorted.Free;
  glColor4fv(@Color);
  RCI.States.SetLineWidth(LineWidth);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  RCI.States.SetGLState(stBlend, Blending);
  RCI.States.SetGLState(stAlphaTest, AlphaTestEnabled);
  RCI.States.SetBlendFunc(Source, Destination);
  RCI.States.SetDepthWriteMask(DepthWrite);
end;
{ @end $883FA4 }

{ @routine $8843F8 TXTracerFXRenderer_RegisterManager }
procedure TXTracerFXRenderer.RegisterManager(Manager: TXTracerFXManager);
begin
  Managers.Add(Manager);
end;
{ @end $8843F8 }

{ @routine $884404 TXTracerFXRenderer_UnregisterAll }
procedure TXTracerFXRenderer.UnregisterAll;
begin
  while Managers.Count > 0 do TXTracerFXManager(Managers[Managers.Count - 1]).SetRenderer(nil);
end;
{ @end $884404 }

{ @routine $884430 TXTracerFXRenderer_UnregisterManager }
procedure TXTracerFXRenderer.UnregisterManager(Manager: TXTracerFXManager);
begin
  Managers.Remove(Manager);
end;
{ @end $884430 }

{ @routine $88443C TXTracerFXLifePreset_Create }
constructor TXTracerFXLifePreset.Create;
begin
  LifeTime := 1;
  Color := cDefColor;
  TraceSize := 0.5;
  WaveLength := 0;
  Amplitude := 0;
  MatTileLength := 1;
end;
{ @end $88443C }

{ @routine $88448C TXTracerFXLifePreset_Assign }
procedure TXTracerFXLifePreset.Assign(Source: TXTracerFXLifePreset);
begin
  if Assigned(Source) then
  begin
    Color := Source.Color;
    LifeTime := Source.LifeTime;
    MatTileLength := Source.MatTileLength;
    TraceSize := Source.TraceSize;
    WaveLength := Source.WaveLength;
    Amplitude := Source.Amplitude;
    ScaleRotation := Source.ScaleRotation;
    Rotation := Source.Rotation;
  end;
end;
{ @end $88448C }

{ @routine $8844CC TXTracerFXLifePreset_Disperse }
procedure TXTracerFXLifePreset.Disperse;
begin
  Color := VectorScale(Color, Random);
  LifeTime := LifeTime * Random;
  MatTileLength := MatTileLength * Random;
  TraceSize := TraceSize * Random;
  WaveLength := WaveLength * Random;
  Amplitude := Amplitude * Random;
end;
{ @end $8844CC }

{ @routine $884538 TXTracerFXLifePreset_Clear }
procedure TXTracerFXLifePreset.Clear;
begin
  Color := NullHmgVector;
  LifeTime := 0;
  MatTileLength := 0;
  TraceSize := 0;
  WaveLength := 0;
  Amplitude := 0;
  ScaleRotation := 0;
  Rotation := 0;
end;
{ @end $884538 }

{ @routine $884570 TXTracerFXLifePreset_LoadFromStruct }
function TXTracerFXLifePreset.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Color := Node.ReadAsColor('Color', cDefColor, 4);
    LifeTime := Node.ReadAsSingle('LifeTime', 1);
    MatTileLength := Node.ReadAsSingle('MatTileLength', 1);
    TraceSize := Node.ReadAsSingle('TraceSize', 0.5);
    WaveLength := Node.ReadAsSingle('WaveLength', 0);
    Amplitude := Node.ReadAsSingle('Amplitude', 0);
    ScaleRotation := Node.ReadAsSingle('ScaleRotation', 0);
    Rotation := Node.ReadAsSingle('Rotation', 0);
    Result := True;
  end;
end;
{ @end $884570 }

{ @routine $8846E0 TXTracerFXLifePreset_SaveToStruct }
function TXTracerFXLifePreset.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Node.WriteAsColor('Color', Color, 4);
  Node.WriteAsSingle('LifeTime', LifeTime);
  Node.WriteAsSingle('MatTileLength', MatTileLength);
  Node.WriteAsSingle('TraceSize', TraceSize);
  Node.WriteAsSingle('WaveLength', WaveLength);
  Node.WriteAsSingle('Amplitude', Amplitude);
  Node.WriteAsSingle('ScaleRotation', ScaleRotation);
  Node.WriteAsSingle('Rotation', Rotation);
  Result := False;
end;
{ @end $8846E0 }

{ @routine $884810 TXTracerFX_Create }
constructor TXTracerFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  if Assigned(AOwner) then SceneObject := OwnerBaseSceneObject else SceneObject := nil;
end;
{ @end $884810 }

{ @routine $884860 TXTracerFX_Destroy }
destructor TXTracerFX.Destroy;
begin
  SetManager(nil);
  inherited Destroy;
end;
{ @end $884860 }

{ @routine $884890 TXTracerFX_DoProgress }
procedure TXTracerFX.DoProgress(const ProgressTime: TProgressTimes);
begin
end;
{ @end $884890 }

{ @routine $884894 TXTracerFX_FriendlyDescription }
class function TXTracerFX.FriendlyDescription: AnsiString;
begin
  Result := 'Tracer FX';
end;
{ @end $884894 }

{ @routine $8848BC TXTracerFX_FriendlyName }
class function TXTracerFX.FriendlyName: AnsiString;
begin
  Result := 'TracerFX';
end;
{ @end $8848BC }

{ @routine $8848E4 TXTracerFX_Render }
procedure TXTracerFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
end;
{ @end $8848E4 }

{ @routine $8848E8 TXTracerFX_SetVectorProperty }
procedure TXTracerFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if Assigned(Particle) and SameText(Key, 'Offset') then
  begin
    Particle.Offset[0] := X;
    Particle.Offset[1] := Y;
    Particle.Offset[2] := Z;
  end;
end;
{ @end $8848E8 }

{ @routine $884934 TXTracerFX_GetVectorProperty }
procedure TXTracerFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if Assigned(Particle) and SameText(Key, 'Offset') then
  begin
    X := Particle.Offset[0];
    Y := Particle.Offset[1];
    Z := Particle.Offset[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $884934 }

{ @routine $8849A0 TXTracerFX_LoadFromStruct }
function TXTracerFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('LibSourceName', FName));
    ManagerName := Node.ReadAsString('LibManagerName', '');
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (GetManager <> Item.FManager) and
        (Item.PFXType = pfxTracer) then
        SetManager(TXTracerFXManager(Item.FManager));
    end;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8849A0 }

{ @routine $884AAC TXTracerFX_SaveToStruct }
function TXTracerFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if GetManager <> nil then Node.WriteAsString('LibManagerName', GetManager.LibManagerName);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $884AAC }

{ @routine $884BC0 TXTracerFX_GetManager }
function TXTracerFX.GetManager: TXTracerFXManager;
begin
  if Assigned(Particle) then Result := Particle.Manager else Result := nil;
end;
{ @end $884BC0 }

{ @routine $884BD0 TXTracerFX_SetManager }
procedure TXTracerFX.SetManager(Value: TXTracerFXManager);
begin
  if Value <> GetManager then
  begin
    if Assigned(Particle) then Particle.FreeParticle;
    if Assigned(Value) then Particle := Value.CreateParticle(Self) else Particle := nil;
  end;
end;
{ @end $884BD0 }

{ @routine $884C08 TXTracerFX_WriteToFiler }
procedure TXTracerFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if GetManager <> nil then Writer.WriteString(GetManager.LibManagerName)
  else Writer.WriteString('');
end;
{ @end $884C08 }

{ @routine $884C50 TXTracerFX_ReadFromFiler }
procedure TXTracerFX.ReadFromFiler(Reader: TReader);
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (GetManager <> Item.FManager) and
      (Item.PFXType = pfxTracer) then
      SetManager(TXTracerFXManager(Item.FManager));
  end;
end;
{ @end $884C50 }

// @unit-initialization $884D44
// @unit-finalization $884CFC
initialization
end.
