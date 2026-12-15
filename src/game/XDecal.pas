unit XDecal;

interface

uses XSeasonType, Classes, SysUtils, OSWScene, OSWGeometry, OSWGraph, OSWSerializer, XHeightField, XMaterialLibraryInterface, OSWPersistentClasses, XShaderLOD, OSWState, OSWTexture;

type
  TXDecalManager = class;

  TXDecal = class(TOSWCustomSceneObject) // @size $158
  public
    function Blended: Boolean; override; // @addr $80A2E4
  public
    FName: AnsiString; // @offset $A8
    FHeightField: TXHeightField; // @offset $AC
    FWidth: Single; // @offset $B0
    FHeight: Single; // @offset $B4
    TexOffset: TAffineVector; // @offset $B8
    ScaleFactor: TAffineVector; // @offset $C4
    TexScale: TAffineVector; // @offset $D0
    Dimensions: TAffineVector; // @offset $DC
    FTexRollAngle: Single; // @offset $E8
    TexSin: Extended; // @offset $F0
    TexCos: Extended; // @offset $100
    FEpsilon: Single; // @offset $10C
    FTexRotateEnable: Boolean; // @offset $110
    FTexScaleEnable: Boolean; // @offset $111
    FTexOffsetEnable: Boolean; // @offset $112
    FTexOffsetByRotate: Boolean; // @offset $113
    FTexFlipVertical: Boolean; // @offset $114
    FSelectionOffset: Single; // @offset $118
    FSelected: Boolean; // @offset $11C
    SelectionColor: TVector; // @offset $120
    XSampling: TOSWSamplingScale; // @offset $130
    YSampling: TOSWSamplingScale; // @offset $134
    Manager: TXDecalManager; // @offset $138
    FMaterialName: AnsiString; // @offset $13C
    FAutumnMaterialName: AnsiString; // @offset $140
    FWinterMaterialName: AnsiString; // @offset $144
    FSpringMaterialName: AnsiString; // @offset $148
    VertexCount: Integer; // @offset $14C
    FReserved150: array[0..1] of Cardinal; // @offset $150
    procedure Assign(Source: TPersistent); override; // @addr $80A0A8 @slot $08
    procedure SeasonChanged; // @addr $80B0CC
    destructor Destroy; override; // @addr $80A05C
    procedure SetTexRollAngle(Texrollangle: Single); // @addr $80A294
    function GetTexRollAngle: Single; // @addr $80A2D4
    procedure SetScaleFactor(const Value: TAffineVector); // @addr $80B208
    procedure SetWidth(Value: Single); // @addr $80B234
    procedure SetHeight(Value: Single); // @addr $80B24C
    procedure SetEpsilon(Value: Single); // @addr $80B264
    function GetSeasonLibMaterialName: AnsiString; // @addr $80B27C
    procedure LoadFromBinStream(Stream: TStream); // @addr $80B358
    procedure SaveToBinStream(Stream: TStream); // @addr $80B5C0
    constructor Create(AOwner: TComponent); override; // @addr $809EF8 @slot $2C
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $80B074 @slot $54 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $80A66C @slot $90
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $80A2E8 @slot $98
    procedure TransformationChanged; override; // @addr $80B1E8 @slot $A8
    procedure StructureChanged; override; // @addr $80B200 @slot $A0
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
  published
    property HeightField: TXHeightField read FHeightField write FHeightField;
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property TexRollAngle: Single read GetTexRollAngle write SetTexRollAngle;
    property Epsilon: Single read FEpsilon write SetEpsilon;
    property TexRotateEnable: Boolean read FTexRotateEnable write FTexRotateEnable;
    property TexScaleEnable: Boolean read FTexScaleEnable write FTexScaleEnable;
    property TexOffsetEnable: Boolean read FTexOffsetEnable write FTexOffsetEnable;
    property TexOffsetByRotate: Boolean read FTexOffsetByRotate write FTexOffsetByRotate;
    property TexFlipVertical: Boolean read FTexFlipVertical write FTexFlipVertical;
    property SelectionOffset: Single read FSelectionOffset write FSelectionOffset;
    property Selected: Boolean read FSelected write FSelected;
    property Name: AnsiString read FName write FName;
    property SummerLibMaterialName: AnsiString read FMaterialName write FMaterialName;
    property AutumnLibMaterialName: AnsiString read FAutumnMaterialName write FAutumnMaterialName;
    property WinterLibMaterialName: AnsiString read FWinterMaterialName write FWinterMaterialName;
    property SpringLibMaterialName: AnsiString read FSpringMaterialName write FSpringMaterialName;
    property SeasonLibMaterialName: AnsiString read GetSeasonLibMaterialName;
  end;

  TXDecalItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    FDecal: TXDecal; // @offset $10
    destructor Destroy; override; // @addr $80B814
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $80B878
    procedure Assign(Source: TPersistent); override; // @addr $80B844 @slot $08
    constructor Create(Collection: TCollection); override; // @addr $80B794 @slot $1C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property Decal: TXDecal read FDecal write FDecal;
  end;

  TXDecalCollection = class(TCollection) // @size $28
  public
    procedure Assign(Source: TPersistent); reintroduce; // @addr $80BE5C
    destructor Destroy; override; // @addr $80BE2C
    procedure LoadFromStream(Stream: TStream); // @addr $80C0FC
    function AddDecalItem: TXDecalItem; // @addr $80BE9C
  public
    FFileName: AnsiString; // @offset $18
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // @offset $1C
    FHeightField: TXHeightField; // @offset $20
    Manager: TXDecalManager; // @offset $24
    function GetDecal(Value: AnsiString): TXDecal; overload; // @addr $80BF3C
    procedure LoadFromFile(const FileName: AnsiString); // @addr $80C09C
    constructor Create; // @addr $80BDD8
    function AddNewDecal(Parent: TOSWBaseSceneObject; Name: AnsiString): TXDecal; overload; // @addr $80BFCC
    function GetDecalItem(Index: Integer): TXDecalItem; // @unbound
    procedure DeleteDecalItem(Index: Integer); // @unbound
    function GetDecalIndex(Name: AnsiString): Integer; // @unbound
    function GetDecal(Index: Integer): TXDecal; overload; // @unbound
    function AddNewDecal(Parent: TOSWBaseSceneObject; Index: Integer): TXDecal; overload; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  published
    property FileName: AnsiString read FFileName write FFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property HeightField: TXHeightField read FHeightField write FHeightField;
  end;

  TXDecalManager = class(TObject) // @size $24
  public
    FDecals: TPersistentObjectList; // @offset $04
    Collection: TXDecalCollection; // @offset $08
    Scene: TOSWBaseSceneObject; // @offset $0C
    FMap: TObject; // @offset $10
    DefaultShaderLOD: TXShaderLODList; // @offset $14
    CubeMapShaderLOD: TXShaderLODList; // @offset $18
    NextDecalIndex: Integer; // @offset $1C
    CustomShaderLODs: TPersistentObjectList; // @offset $20
    constructor Create; // @addr $80C46C
    destructor Destroy; reintroduce; // @addr $80C564
    procedure Clear; // @addr $80C5C4
    function AddNewDecal: TXDecal; overload; // @addr $80C5D0
    procedure SaveToBinStream(Stream: TStream); // @addr $80CA70
    procedure CreateShaderAssets; // @addr $80C164
    procedure ClearShaderAssets; // @addr $80C1A4
    procedure DestroyShaderAssets; // @addr $80C188
    function GetOrCreateShaderLODListByID(ID: Integer): TXShaderLODList; // @addr $80C1B8
    function GetShaderLODListMaxDist: Single; // @addr $80C370
    procedure SetShaderLODListMaxDist(Value: Single); // @addr $80C3FC
    procedure DeleteDecalAndFree(Index: Integer); overload; // @addr $80C7EC
    procedure DeleteDecalAndFree(Value: TXDecal); overload; // @addr $80C7D0 @identity DeleteDecalAndFreeObject
    procedure DeleteDecal(Index: Integer); overload; // @addr $80C840
    function GetDecal(Index: Integer): TXDecal; overload; // @addr $80C858 @identity GetDecalByIndex
    function GetDecalIndex(Value: TXDecal): Integer; // @addr $80C9CC
    procedure SetParent(Value: TOSWBaseSceneObject); // @addr $80C9E4
    procedure SeasonChanged; // @addr $80C9E8
    procedure CalcShaderLODListMaxDist; // @addr $80C274
    procedure SetDecalCollection(Value: TXDecalCollection); // @addr $80C9D8
    function GetSeasonType: TXSeasonType; // @addr $80C260
    procedure DeleteDecal(Value: TXDecal); overload; // @addr $80C824 @identity DeleteDecalObject
    function AddNewDecal(Parent: TOSWBaseSceneObject; Name: AnsiString): TXDecal; overload; // @addr $80C728 @identity AddNewDecalWithParent
    function GetDecal(Name, LibMaterialName: AnsiString): TXDecal; overload; // @addr $80C904
    function GetDecal(Name: AnsiString): TXDecal; overload; // @addr $80C874 @identity GetDecalByName
    function GetDecalCount: Integer; // @addr $80CA14
    procedure LoadFromBinStream(Stream: TStream); // @addr $80CA1C
    function AddNewDecal(Name: AnsiString): TXDecal; overload; // @addr $80C680 @identity AddNewDecalByName
    function Add(Decal: TXDecal): Integer; // @unbound
    function AddNewDecal(Index: Integer): TXDecal; overload; // @unbound
    function AddNewDecal(Parent: TOSWBaseSceneObject; Index: Integer): TXDecal; overload; // @unbound
    procedure Assign(Source: TXDecalManager); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
  published
    property DecalCollection: TXDecalCollection read Collection write SetDecalCollection;
    property Parent: TOSWBaseSceneObject read Scene write SetParent;
    property Count: Integer read GetDecalCount;
    property Map: TObject read FMap write FMap;
    property SeasonType: TXSeasonType read GetSeasonType;
    property UniqID: Integer read NextDecalIndex;
  end;

implementation

uses OSWVectorTypes, XMap, XMisc, OSWXOpenGL, OSWOpenGL, XLightShader, XBaseActor, XSpacePartition, XRenderPool, OSWApplicationFileIO;

{ @routine $809EF8 TXDecal_Create }
constructor TXDecal.Create(AOwner: TComponent);
begin
  FTexRotateEnable := False;
  FTexScaleEnable := False;
  FTexOffsetEnable := False;
  FTexOffsetByRotate := False;
  FTexFlipVertical := False;
  inherited Create(AOwner);
  XSampling := TOSWSamplingScale.Create(nil);
  YSampling := TOSWSamplingScale.Create(nil);
  FEpsilon := 0.1;
  FWidth := 4;
  FHeight := 4;
  FPosition.AsAffineVector := NullVector;
  TexOffset[0] := 0;
  TexOffset[1] := 0;
  ScaleFactor[0] := 1;
  ScaleFactor[1] := 1;
  TexScale[0] := 1;
  TexScale[1] := 1;
  FTexRollAngle := 0;
  SelectionOffset := 0.1;
  SelectionColor := clrRed;
  ObjectStyle := ObjectStyle + [osDirectDraw];
  Selected := False;
  FName := '';
  FMaterialName := '';
  FAutumnMaterialName := '';
  FWinterMaterialName := '';
  FSpringMaterialName := '';
  VertexCount := 0;
end;
{ @end $809EF8 }

{ @routine $80A05C TXDecal_Destroy }
destructor TXDecal.Destroy;
begin
  if Assigned(Manager) then Manager.DeleteDecal(Self);
  XSampling.Free;
  YSampling.Free;
  inherited Destroy;
end;
{ @end $80A05C }

{ @routine $80A0A8 TXDecal_Assign }
procedure TXDecal.Assign(Source: TPersistent);
begin
  if Source is TXDecal then
    with TXDecal(Source) do
    begin
      Self.ScaleFactor := ScaleFactor;
      Self.TexScale := TexScale;
      Self.TexOffset := TexOffset;
      Self.Dimensions := Dimensions;
      Self.Material.SetMaterialLibrary(Material.MaterialLibrary);
      Self.Material.SetLibMaterialName(Material.LibMaterialName);
      Self.HeightField := HeightField;
      Self.FTexRotateEnable := FTexRotateEnable;
      Self.FTexScaleEnable := FTexScaleEnable;
      Self.FTexOffsetEnable := FTexOffsetEnable;
      Self.FTexOffsetByRotate := FTexOffsetByRotate;
      Self.FTexFlipVertical := FTexFlipVertical;
      Self.Selected := Selected;
      Self.FEpsilon := Epsilon;
      Self.FWidth := Width;
      Self.FHeight := Height;
      Self.FTexRollAngle := GetTexRollAngle;
      Self.FName := FName;
      Self.SelectionColor := SelectionColor;
      Self.FPosition.Assign(FPosition);
      Self.Manager := Manager;
      Self.FMaterialName := FMaterialName;
      Self.FAutumnMaterialName := FAutumnMaterialName;
      Self.FWinterMaterialName := FWinterMaterialName;
      Self.FSpringMaterialName := FSpringMaterialName;
    end
  else
    inherited Assign(Source);
end;
{ @end $80A0A8 }

{ @routine $80A294 TXDecal_SetTexRollAngle }
procedure TXDecal.SetTexRollAngle(Texrollangle: Single);
begin
  FTexRollAngle := Texrollangle;
  OSWGeometry.SinCos(OSWGeometry.DegToRad(Texrollangle), TexSin, TexCos);
  StructureChanged;
end;
{ @end $80A294 }

{ @routine $80A2D4 TXDecal_GetTexRollAngle }
function TXDecal.GetTexRollAngle: Single;
begin
  Result := FTexRollAngle;
end;
{ @end $80A2D4 }

{ @routine $80A2E4 TXDecal_Blended }
function TXDecal.Blended: Boolean;
begin
  Result := False;
end;
{ @end $80A2E4 }

{ @routine $80A2E8 TXDecal_DoRender }
procedure TXDecal.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Left, Top, Right, Bottom: Single;
  DepthTest, Blending, Texture2D, AlphaTest, Lighting: Boolean;
  SavedColor: TVector;
begin
  if not RCI.IgnoreMaterials then
  begin
    if (stagDynamicUniforms in RCI.States.ShaderOptions) and (RCI.States.AppliedShader <> nil) and
      (TXLightShader(RCI.States.AppliedShader).ActiveShader <> nil) then
      TXLightShader(RCI.States.AppliedShader).ActiveShader.ApplyDynamicUniforms(RCI, Self);
    glCallList(GetHandle(RCI));
    vMeshesTriangleCount := vMeshesTriangleCount + VertexCount;
    vMeshesRenderCount := vMeshesRenderCount + 1;
    if Selected then
    begin
      Left := -Width * ScaleFactor[0] * 0.5;
      Top := -Height * ScaleFactor[1] * 0.5;
      Right := Width * ScaleFactor[0] * 0.5;
      Bottom := Height * ScaleFactor[1] * 0.5;
      DepthTest := stDepthTest in RCI.States.EnabledStates;
      Blending := stBlend in RCI.States.EnabledStates;
      Texture2D := stTexture2D in RCI.States.EnabledStates;
      AlphaTest := stAlphaTest in RCI.States.EnabledStates;
      Lighting := stLighting in RCI.States.EnabledStates;
      glGetFloatv($B00, @SavedColor);
      RCI.States.Disable(stDepthTest);
      RCI.States.Disable(stBlend);
      RCI.States.Disable(stTexture2D);
      RCI.States.Disable(stAlphaTest);
      RCI.States.Disable(stLighting);
      glColor4fv(@SelectionColor);
      glBegin(2);
      glVertex3f(Left - SelectionOffset, Dimensions[1] + Epsilon, Top - SelectionOffset);
      glVertex3f(Left - SelectionOffset, Dimensions[1] + Epsilon, Bottom + SelectionOffset);
      glVertex3f(Right + SelectionOffset, Dimensions[1] + Epsilon, Bottom + SelectionOffset);
      glVertex3f(Right + SelectionOffset, Dimensions[1] + Epsilon, Top - SelectionOffset);
      glEnd;
      glColor4fv(@SavedColor);
      RCI.States.SetGLState(stLighting, Lighting);
      RCI.States.SetGLState(stAlphaTest, AlphaTest);
      RCI.States.SetGLState(stTexture2D, Texture2D);
      RCI.States.SetGLState(stBlend, Blending);
      RCI.States.SetGLState(stDepthTest, DepthTest);
    end;
  end;
end;
{ @end $80A2E8 }

{ @routine $80A66C TXDecal_BuildList }
procedure TXDecal.BuildList(var RCI: TRenderContextInfo);
var
  Angle, NeighborHeight: Single;
  MinX, MinZ, MaxX, MaxZ: Integer;
  ScaledWidth, ScaledHeight: Single;
  SampleUV: THeightFieldTexCoord;
  SampleColor: TVector4f;
  Positions: array of array of TVector3f;
  Normals: array of array of TVector3f;
  TexCoords: array of array of TTexPoint;
  Z, X: Integer;
begin
  VertexCount := 0;
  if Assigned(HeightField) and not RCI.IgnoreMaterials then
  begin
    if ScaleFactor[0] <> 0 then ScaledWidth := Width * ScaleFactor[0]
    else ScaledWidth := Width;
    if ScaleFactor[1] <> 0 then ScaledHeight := Height * ScaleFactor[1]
    else ScaledHeight := Height;
    if (ScaledWidth <= 0) or (ScaledHeight <= 0) then Exit;
    MinX := OSWGeometry.Floor(FPosition.FCoords[0] - ScaledWidth * 0.5);
    MinZ := OSWGeometry.Floor(FPosition.FCoords[2] - ScaledHeight * 0.5);
    MaxX := OSWGeometry.Floor(ScaledWidth * 0.5 + FPosition.FCoords[0] + 1);
    MaxZ := OSWGeometry.Floor(ScaledHeight * 0.5 + FPosition.FCoords[2] + 1);
    SetLength(Positions, MaxZ - MinZ + 1, MaxX - MinX + 1);
    SetLength(Normals, MaxZ - MinZ + 1, MaxX - MinX + 1);
    SetLength(TexCoords, MaxZ - MinZ + 1, MaxX - MinX + 1);
    for Z := 0 to Length(Positions) - 1 do
      for X := 0 to Length(Positions[Z]) - 1 do
      begin
        Positions[Z, X] := AffineVectorMake(X + MinX, 0, Z + MinZ);
        HeightField.OnGetHeight(Positions[Z, X][0], -Positions[Z, X][2], Positions[Z, X][1], SampleColor, SampleUV);
        Positions[Z, X][1] := Positions[Z, X][1] + Epsilon;
        Normals[Z, X] := YVector;
        HeightField.OnGetHeight(Positions[Z, X][0], -(Positions[Z, X][2] + 1), NeighborHeight, SampleColor, SampleUV);
        Normals[Z, X][2] := Normals[Z, X][2] + (Positions[Z, X][1] - NeighborHeight);
        HeightField.OnGetHeight(Positions[Z, X][0], -(Positions[Z, X][2] - 1), NeighborHeight, SampleColor, SampleUV);
        Normals[Z, X][2] := Normals[Z, X][2] + (NeighborHeight - Positions[Z, X][1]);
        HeightField.OnGetHeight(Positions[Z, X][0] + 1, -Positions[Z, X][2], NeighborHeight, SampleColor, SampleUV);
        Normals[Z, X][0] := Normals[Z, X][0] + (Positions[Z, X][1] - NeighborHeight);
        HeightField.OnGetHeight(Positions[Z, X][0] - 1, -Positions[Z, X][2], NeighborHeight, SampleColor, SampleUV);
        Normals[Z, X][0] := Normals[Z, X][0] + (NeighborHeight - Positions[Z, X][1]);
        NormalizeVector(Normals[Z, X]);
        if FTexFlipVertical then
        begin
          TexCoords[Z, X].T := (AffineVectorMake(X + MinX, 0, Z + MinZ)[0] - (FPosition.FCoords[0] - ScaledWidth * 0.5)) / ScaledWidth;
          TexCoords[Z, X].S := (AffineVectorMake(X + MinX, 0, Z + MinZ)[2] - (FPosition.FCoords[2] - ScaledHeight * 0.5)) / ScaledHeight;
        end
        else
        begin
          TexCoords[Z, X].S := (AffineVectorMake(X + MinX, 0, Z + MinZ)[0] - (FPosition.FCoords[0] - ScaledWidth * 0.5)) / ScaledWidth;
          TexCoords[Z, X].T := (AffineVectorMake(X + MinX, 0, Z + MinZ)[2] - (FPosition.FCoords[2] - ScaledHeight * 0.5)) / ScaledHeight;
        end;
      end;
    if FTexRotateEnable then Angle := GetTexRollAngle
    else Angle := 0;
    if FTexFlipVertical then Angle := Angle - 90;
    Dimensions := AffineVectorMake(FPosition.FCoords[0], Positions[Length(Positions) div 2, Length(Positions[0]) div 2][1], FPosition.FCoords[2]);
    glMatrixMode($1702);
    glPushMatrix;
    glLoadIdentity;
    if FTexOffsetByRotate then
    begin
      if FTexRotateEnable or FTexFlipVertical then
      begin
        glTranslated(0.5, 0.5, 0);
        glRotated(Angle, 0, 0, 1);
        glTranslated(-0.5, -0.5, 0);
      end;
      if FTexOffsetEnable then glTranslated(TexOffset[0], TexOffset[1], 0);
    end
    else
    begin
      if FTexOffsetEnable then glTranslated(TexOffset[0], TexOffset[1], 0);
      if FTexRotateEnable or FTexFlipVertical then
      begin
        glTranslated(0.5, 0.5, 0);
        glRotated(Angle, 0, 0, 1);
        glTranslated(-0.5, -0.5, 0);
      end;
    end;
    if FTexScaleEnable then glScalef(TexScale[0], TexScale[1], 0);
    glMatrixMode($1700);
    glPushMatrix;
    glTranslatef(-FPosition.FCoords[0], -FPosition.FCoords[1], -FPosition.FCoords[2]);
    RCI.States.InvertGLFrontFace;
    glBegin(5);
    for Z := 0 to Length(Positions) - 2 do
    begin
      for X := 0 to Length(Positions[Z]) - 1 do
      begin
        glNormal3fv(@Normals[Z + 1, X]);
        glTexCoord2fv(@TexCoords[Z + 1, X]);
        glVertex3fv(@Positions[Z + 1, X]);
        glNormal3fv(@Normals[Z, X]);
        glTexCoord2fv(@TexCoords[Z, X]);
        glVertex3fv(@Positions[Z, X]);
      end;
      if Z < Length(Positions) - 2 then
      begin
        glVertex3fv(@Positions[Z, Length(Positions[Z]) - 1]);
        glVertex3fv(@Positions[Z + 2, 0]);
      end;
    end;
    glEnd;
    RCI.States.ResetGLFrontFace;
    glPopMatrix;
    glMatrixMode($1702);
    glPopMatrix;
    glMatrixMode($1700);
    VertexCount := (Length(Positions) - 1) * (Length(Positions[0]) - 1) * 2;
  end;
end;
{ @end $80A66C }

{ @routine $80B074 TXDecal_AxisAlignedDimensionsUnscaled }
function TXDecal.AxisAlignedDimensionsUnscaled: TVector;
begin
  if Assigned(HeightField) then
  begin
    Result[0] := Width * ScaleFactor[0] * 0.5;
    Result[1] := Dimensions[1];
    Result[2] := Height * ScaleFactor[1] * 0.5;
    Result[3] := 0;
  end else Result := inherited AxisAlignedDimensionsUnscaled;
end;
{ @end $80B074 }

{ @routine $80B0CC TXDecal_SeasonChanged }
procedure TXDecal.SeasonChanged;
var
  Definition: TXShaderLODList;
begin
  Material.SetLibMaterialName(GetSeasonLibMaterialName);
  if (FParent is TXSpacePartition) and (Material.LibMaterial <> nil) then
  begin
    if Material.LibMaterial.Tag < 0 then
      Definition := Manager.GetOrCreateShaderLODListByID(Abs(Material.LibMaterial.Tag))
    else if (Material.LibMaterial.GetLibMaterial2 <> nil) or
            (Material.LibMaterial.FShaderTextures.Count > 0) then
      Definition := Manager.CubeMapShaderLOD
    else Definition := Manager.DefaultShaderLOD;
    if Definition = nil then Definition := Manager.DefaultShaderLOD;
    TXSpaceChild(FSpatialData).FRenderCallbacks := TXRenderShaderLODList(
      TXSpacePartition(FParent).FShaderPools.RequestPoolFor(Definition, Material.LibMaterial,
        TXSpacePartition(FParent).DoRenderDecalPool, nil, 1));
  end;
end;
{ @end $80B0CC }

{ @routine $80B1E8 TXDecal_TransformationChanged }
procedure TXDecal.TransformationChanged;
begin
  inherited TransformationChanged;
  StructureChanged;
end;
{ @end $80B1E8 }

{ @routine $80B200 TXDecal_StructureChanged }
procedure TXDecal.StructureChanged;
begin
  inherited StructureChanged;
end;
{ @end $80B200 }

{ @routine $80B208 TXDecal_SetScaleFactor }
procedure TXDecal.SetScaleFactor(const Value: TAffineVector);
begin
  ScaleFactor := Value;
  StructureChanged;
end;
{ @end $80B208 }

{ @routine $80B234 TXDecal_SetWidth }
procedure TXDecal.SetWidth(Value: Single);
begin
  FWidth := Value;
  StructureChanged;
end;
{ @end $80B234 }

{ @routine $80B24C TXDecal_SetHeight }
procedure TXDecal.SetHeight(Value: Single);
begin
  FHeight := Value;
  StructureChanged;
end;
{ @end $80B24C }

{ @routine $80B264 TXDecal_SetEpsilon }
procedure TXDecal.SetEpsilon(Value: Single);
begin
  FEpsilon := Value;
  StructureChanged;
end;
{ @end $80B264 }

{ @routine $80B27C TXDecal_GetSeasonLibMaterialName }
function TXDecal.GetSeasonLibMaterialName: AnsiString;
begin
  Result := Material.LibMaterialName;
  if Assigned(Manager) then
  begin
    if (Manager.GetSeasonType = stSummer) and (Length(FMaterialName) > 0) then
      Result := FMaterialName
    else if (Manager.GetSeasonType = stAutumn) and (Length(FAutumnMaterialName) > 0) then
      Result := FAutumnMaterialName
    else if (Manager.GetSeasonType = stWinter) and (Length(FWinterMaterialName) > 0) then
      Result := FWinterMaterialName
    else if (Manager.GetSeasonType = stSpring) and (Length(FSpringMaterialName) > 0) then
      Result := FSpringMaterialName;
  end;
end;
{ @end $80B27C }

procedure TXDecal.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not FileStreamExists(FileName) then Exit;
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $80B358 TXDecal_LoadFromBinStream }
procedure TXDecal.LoadFromBinStream(Stream: TStream);
var Value: Single;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(FWidth, SizeOf(Width));
    Stream.Read(FHeight, SizeOf(Height));
    Stream.Read(Value, SizeOf(Value));
    FPosition.SetCoordinate(0, Value);
    Stream.Read(Value, SizeOf(Value));
    FPosition.SetCoordinate(2, Value);
    Stream.Read(Value, SizeOf(Value));
    TexOffset[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    TexOffset[1] := Value;
    Stream.Read(Value, SizeOf(Value));
    ScaleFactor[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    ScaleFactor[1] := Value;
    Stream.Read(Value, SizeOf(Value));
    TexScale[0] := Value;
    Stream.Read(Value, SizeOf(Value));
    TexScale[1] := Value;
    Stream.Read(FTexRollAngle, SizeOf(FTexRollAngle));
    Stream.Read(FEpsilon, SizeOf(Epsilon));
    Stream.Read(FTexRotateEnable, SizeOf(FTexRotateEnable));
    Stream.Read(FTexScaleEnable, SizeOf(FTexScaleEnable));
    Stream.Read(FTexOffsetEnable, SizeOf(FTexOffsetEnable));
    Stream.Read(FTexOffsetByRotate, SizeOf(FTexOffsetByRotate));
    Stream.Read(FTexFlipVertical, SizeOf(FTexFlipVertical));
    Stream.Read(SelectionColor, SizeOf(SelectionColor));
    Material.SetLibMaterialName(LoadStrStream(Stream));
    FName := LoadStrStream(Stream);
    FMaterialName := LoadStrStream(Stream);
    FAutumnMaterialName := LoadStrStream(Stream);
    FWinterMaterialName := LoadStrStream(Stream);
    FSpringMaterialName := LoadStrStream(Stream);
    SeasonChanged;
  end;
end;
{ @end $80B358 }

procedure TXDecal.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $80B5C0 TXDecal_SaveToBinStream }
procedure TXDecal.SaveToBinStream(Stream: TStream);
var Value: Single;
begin
  if Assigned(Stream) then
  begin
    Stream.Write(Width, SizeOf(Width));
    Stream.Write(Height, SizeOf(Height));
    Value := FPosition.FCoords[0];
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.FCoords[2];
    Stream.Write(Value, SizeOf(Value));
    Value := TexOffset[0];
    Stream.Write(Value, SizeOf(Value));
    Value := TexOffset[1];
    Stream.Write(Value, SizeOf(Value));
    Value := ScaleFactor[0];
    Stream.Write(Value, SizeOf(Value));
    Value := ScaleFactor[1];
    Stream.Write(Value, SizeOf(Value));
    Value := TexScale[0];
    Stream.Write(Value, SizeOf(Value));
    Value := TexScale[1];
    Stream.Write(Value, SizeOf(Value));
    Stream.Write(FTexRollAngle, SizeOf(FTexRollAngle));
    Stream.Write(Epsilon, SizeOf(Epsilon));
    Stream.Write(FTexRotateEnable, SizeOf(FTexRotateEnable));
    Stream.Write(FTexScaleEnable, SizeOf(FTexScaleEnable));
    Stream.Write(FTexOffsetEnable, SizeOf(FTexOffsetEnable));
    Stream.Write(FTexOffsetByRotate, SizeOf(FTexOffsetByRotate));
    Stream.Write(FTexFlipVertical, SizeOf(FTexFlipVertical));
    Stream.Write(SelectionColor, SizeOf(SelectionColor));
    SaveStrStream(Stream, Material.LibMaterialName);
    SaveStrStream(Stream, FName);
    SaveStrStream(Stream, FMaterialName);
    SaveStrStream(Stream, FAutumnMaterialName);
    SaveStrStream(Stream, FWinterMaterialName);
    SaveStrStream(Stream, FSpringMaterialName);
  end;
end;
{ @end $80B5C0 }

{ @routine $80B794 TXDecalItem_Create }
constructor TXDecalItem.Create(Collection: TCollection);
begin
  Decal := TXDecal.Create(nil);
  Decal.Manager := TXDecalCollection(Collection).Manager;
  Name := 'DefName';
  inherited Create(Collection);
end;
{ @end $80B794 }

{ @routine $80B814 TXDecalItem_Destroy }
destructor TXDecalItem.Destroy;
begin
  Decal.Destroy;
  inherited Destroy;
end;
{ @end $80B814 }

{ @routine $80B844 TXDecalItem_Assign }
procedure TXDecalItem.Assign(Source: TPersistent);
begin
  if Source is TXDecalItem then
  begin
    Name := TXDecalItem(Source).Name;
    Decal.Assign(TXDecalItem(Source).Decal);
  end;
end;
{ @end $80B844 }

{ @routine $80B878 TXDecalItem_LoadFromStruct }
function TXDecalItem.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Number: Single;
  Flag: Boolean;
  Position: TVector;
  MaterialNode: TOSWParserStruct;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Text := '';
    Node.DoAsString(Text, 'name');
    Name := Text;
    Decal.FName := Text;
    Node := Node.GetChild('decal');
    if Assigned(Node) then
    begin
      Text := '';
      MaterialNode := Node.GetChild('material');
      if Assigned(MaterialNode) then MaterialNode.DoAsString(Text, 'libmaterialname');
      Decal.Material.SetLibMaterialName(Text);
      Decal.FMaterialName := Node.ReadAsString('SummerLibMaterialName', '');
      Decal.FAutumnMaterialName := Node.ReadAsString('AutumnLibMaterialName', '');
      Decal.FWinterMaterialName := Node.ReadAsString('WinterLibMaterialName', '');
      Decal.FSpringMaterialName := Node.ReadAsString('SpringLibMaterialName', '');
      Number := 4;
      Node.DoAsSingle(Number, 'width');
      Decal.SetWidth(Number);
      Number := 4;
      Node.DoAsSingle(Number, 'height');
      Decal.SetHeight(Number);
      Flag := False;
      Node.DoAsBoolean(Flag, 'selected');
      Decal.Selected := Flag;
      Position := NullHmgVector;
      Node.DoAsVector(Position, 'position', 2);
      Decal.FPosition.AsVector := Position;
      Decal.TexOffset := Node.ReadAsAffineVector('texoffset', NullVector, 2);
      Decal.SetScaleFactor(Node.ReadAsAffineVector('scalefactor', XYZVector, 2));
      Decal.TexScale := Node.ReadAsAffineVector('texscale', XYZVector, 2);
      Number := 0;
      Node.DoAsSingle(Number, 'texrollangle');
      Decal.SetTexRollAngle(Number);
      Number := 0.01;
      Node.DoAsSingle(Number, 'epsilon');
      Decal.SetEpsilon(Number);
      Flag := True;
      Node.DoAsBoolean(Flag, 'texrotateenable');
      Decal.FTexRotateEnable := Flag;
      Flag := True;
      Node.DoAsBoolean(Flag, 'texscaleenable');
      Decal.FTexScaleEnable := Flag;
      Flag := True;
      Node.DoAsBoolean(Flag, 'texoffsetenable');
      Decal.FTexOffsetEnable := Flag;
      Flag := True;
      Node.DoAsBoolean(Flag, 'texoffsetbyrotate');
      Decal.FTexOffsetByRotate := Flag;
      Flag := False;
      Node.DoAsBoolean(Flag, 'texflipvertical');
      Decal.FTexFlipVertical := Flag;
    end;
    Result := True;
  end;
end;
{ @end $80B878 }

function TXDecalItem.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Number: Single;
  Flag: Boolean;
  Position: TVector;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Text := Decal.Name;
    Node.DoAsString(Text, 'name');
    Node := Node.AddChild('Decal');
    Text := Decal.Material.LibMaterialName;
    Node.DoAsString(Text, 'material.libmaterialname');
    Node.WriteAsString('SummerLibMaterialName', Decal.SummerLibMaterialName);
    Node.WriteAsString('AutumnLibMaterialName', Decal.AutumnLibMaterialName);
    Node.WriteAsString('WinterLibMaterialName', Decal.WinterLibMaterialName);
    Node.WriteAsString('SpringLibMaterialName', Decal.SpringLibMaterialName);
    Number := Decal.Width;
    Node.DoAsSingle(Number, 'width');
    Number := Decal.Height;
    Node.DoAsSingle(Number, 'height');
    Flag := Decal.Selected;
    Node.DoAsBoolean(Flag, 'selected');
    Position := Decal.FPosition.AsVector;
    Node.DoAsVector(Position, 'position', 2);
    Node.WriteAsAffineVector('texoffset', Decal.TexOffset, 2);
    Node.WriteAsAffineVector('scalefactor', Decal.ScaleFactor, 2);
    Node.WriteAsAffineVector('texscale', Decal.TexScale, 2);
    Number := Decal.TexRollAngle;
    Node.DoAsSingle(Number, 'texrollangle');
    Number := Decal.Epsilon;
    Node.DoAsSingle(Number, 'epsilon');
    Flag := Decal.TexRotateEnable;
    Node.DoAsBoolean(Flag, 'texrotateenable');
    Flag := Decal.TexScaleEnable;
    Node.DoAsBoolean(Flag, 'texscaleenable');
    Flag := Decal.TexOffsetEnable;
    Node.DoAsBoolean(Flag, 'texoffsetenable');
    Flag := Decal.TexOffsetByRotate;
    Node.DoAsBoolean(Flag, 'texoffsetbyrotate');
    Flag := Decal.TexFlipVertical;
    Node.DoAsBoolean(Flag, 'texflipvertical');
    Result := True;
  end;
end;

{ @routine $80BDD8 TXDecalCollection_Create }
constructor TXDecalCollection.Create;
begin
  FileName := '';
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  inherited Create(TXDecalItem);
end;
{ @end $80BDD8 }

{ @routine $80BE2C TXDecalCollection_Destroy }
destructor TXDecalCollection.Destroy;
begin
  MaterialLibraryInterface.Destroy;
  inherited Destroy;
end;
{ @end $80BE2C }

{ @routine $80BE5C TXDecalCollection_Assign }
procedure TXDecalCollection.Assign(Source: TPersistent);
begin
  if Source is TXDecalCollection then
    with TXDecalCollection(Source) do
    begin
      Self.FMaterialLibraryInterface := MaterialLibraryInterface;
      Self.HeightField := HeightField;
      Self.FileName := FileName;
      inherited Assign(Source);
    end;
end;
{ @end $80BE5C }

{ @routine $80BE9C TXDecalCollection_AddDecalItem }
function TXDecalCollection.AddDecalItem: TXDecalItem;
begin
  Result := TXDecalItem(Add);
  Result.Name := 'DefaultName' + IntToStr(Count - 1);
  if MaterialLibraryInterface <> nil then
    Result.Decal.Material.SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
  if HeightField <> nil then Result.Decal.HeightField := HeightField;
end;
{ @end $80BE9C }

function TXDecalCollection.GetDecalItem(Index: Integer): TXDecalItem;
begin
  Result := nil;
  if (Index >= 0) and (Index < Count) then Result := TXDecalItem(Items[Index]);
end;

procedure TXDecalCollection.DeleteDecalItem(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then Delete(Index);
end;

function TXDecalCollection.GetDecalIndex(Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TXDecalItem(Items[I]).Name, Name) then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $80BF3C TXDecalCollection_GetDecal }
function TXDecalCollection.GetDecal(Value: AnsiString): TXDecal;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(TXDecalItem(Items[I]).Name, Value) then
    begin
      Result := TXDecalItem(Items[I]).Decal;
      Break;
    end;
end;
{ @end $80BF3C }

function TXDecalCollection.GetDecal(Index: Integer): TXDecal;
begin
  if (Index >= 0) and (Index < Count) then Result := TXDecalItem(Items[Index]).Decal
  else Result := nil;
end;

{ @routine $80BFCC TXDecalCollection_AddNewDecal }
function TXDecalCollection.AddNewDecal(Parent: TOSWBaseSceneObject; Name: AnsiString): TXDecal;
var
  I: Integer;
begin
  Result := nil;
  if Parent <> nil then
  begin
    Result := TXDecal(Parent.AddNewChild(TXDecal));
    if Result <> nil then
    begin
      Result.Material.SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
      Result.HeightField := HeightField;
      for I := 0 to Count - 1 do
        if CompareStr(TXDecalItem(Items[I]).Name, Name) = 0 then
        begin
          Result.Assign(TXDecalItem(Items[I]).Decal);
          Result.SeasonChanged;
          Break;
        end;
    end;
  end;
end;
{ @end $80BFCC }

function TXDecalCollection.AddNewDecal(Parent: TOSWBaseSceneObject; Index: Integer): TXDecal;
begin
  Result := nil;
  if Assigned(Parent) then
  begin
    Result := TXDecal(Parent.AddNewChild(TXDecal));
    if Assigned(Result) then
    begin
      Result.Assign(TXDecalItem(Items[Index]).Decal);
      Result.Material.SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
      Result.HeightField := HeightField;
      Result.SeasonChanged;
    end;
  end;
end;

{ @routine $80C09C TXDecalCollection_LoadFromFile }
procedure TXDecalCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromStream(Stream);
    Self.FileName := FileName;
  finally
    Stream.Free;
  end;
end;
{ @end $80C09C }

{ @routine $80C0FC TXDecalCollection_LoadFromStream }
procedure TXDecalCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clear;
  for Index := 0 to Parser.GetCount - 1 do
    AddDecalItem.LoadFromStruct(Parser.GetSection(Index));
  Parser.Free;
  Manager.CalcShaderLODListMaxDist;
end;
{ @end $80C0FC }

procedure TXDecalCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXDecalCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    TXDecalItem(Items[I]).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $80C164 TXDecalManager_CreateShaderAssets }
procedure TXDecalManager.CreateShaderAssets;
begin
  if not Assigned(CustomShaderLODs) then
  begin
    CustomShaderLODs := TPersistentObjectList.Create;
    CustomShaderLODs.ReleaseStorageOnClear := False;
  end;
end;
{ @end $80C164 }

{ @routine $80C188 TXDecalManager_DestroyShaderAssets }
procedure TXDecalManager.DestroyShaderAssets;
begin
  if Assigned(CustomShaderLODs) then
  begin
    ClearShaderAssets;
    FreeAndNil(CustomShaderLODs);
  end;
end;
{ @end $80C188 }

{ @routine $80C1A4 TXDecalManager_ClearShaderAssets }
procedure TXDecalManager.ClearShaderAssets;
begin
  if Assigned(CustomShaderLODs) then CustomShaderLODs.Clean;
end;
{ @end $80C1A4 }

{ @routine $80C1B8 TXDecalManager_GetOrCreateShaderLODListByID }
function TXDecalManager.GetOrCreateShaderLODListByID(ID: Integer): TXShaderLODList;
var
  I: Integer;
  Entry: TXShaderLOD;
begin
  Result := nil;
  if not Assigned(CustomShaderLODs) then CreateShaderAssets;
  for I := 0 to CustomShaderLODs.Count - 1 do
    if TXShaderLODList(CustomShaderLODs.List^[I]).GetIndByID(ID) <> -1 then
    begin
      Result := TXShaderLODList(CustomShaderLODs.List^[I]);
      Break;
    end;
  if not Assigned(Result) then
  begin
    Result := TXShaderLODList.Create;
    Entry := Result.Add;
    Entry.ShaderID := ID;
    Entry.ShaderIDIM := -2;
    Entry.MatDisableInIMMode := True;
    Entry.NoRenderInIMMode := True;
    Entry.SetMinDist(0);
    Entry.SetMaxDist(GetShaderLODListMaxDist);
    Result.CalcMinMax;
    CustomShaderLODs.Add(Result);
  end;
end;
{ @end $80C1B8 }

{ @routine $80C260 TXDecalManager_GetSeasonType }
function TXDecalManager.GetSeasonType: TXSeasonType;
begin
  if Assigned(Map) then Result := TXMap(Map).FSeasonSet.DefaultIndex
  else Result := stSummer;
end;
{ @end $80C260 }

{ @routine $80C274 TXDecalManager_CalcShaderLODListMaxDist }
procedure TXDecalManager.CalcShaderLODListMaxDist;
var
  MaxTag, I: Integer;
begin
  if Collection <> nil then
  begin
    MaxTag := 0;
    for I := Collection.MaterialLibraryInterface.GetCountMaterials - 1 downto 0 do
      if Collection.MaterialLibraryInterface.GetMaterialLib(I).Tag > MaxTag then
        MaxTag := Collection.MaterialLibraryInterface.GetMaterialLib(I).Tag;
    for I := 0 to DefaultShaderLOD.Count - 1 do
      if MaxTag > DefaultShaderLOD.Get(I).MaxDist then
        DefaultShaderLOD.Get(I).SetMaxDist(MaxTag);
    DefaultShaderLOD.CalcMinMax;
    for I := 0 to CubeMapShaderLOD.Count - 1 do
      if MaxTag > CubeMapShaderLOD.Get(I).MaxDist then
        CubeMapShaderLOD.Get(I).SetMaxDist(MaxTag);
    CubeMapShaderLOD.CalcMinMax;
  end;
end;
{ @end $80C274 }

{ @routine $80C370 TXDecalManager_GetShaderLODListMaxDist }
function TXDecalManager.GetShaderLODListMaxDist: Single;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to DefaultShaderLOD.Count - 1 do
    if DefaultShaderLOD.Get(I).MaxDist > Result then
      Result := DefaultShaderLOD.Get(I).MaxDist;
  for I := 0 to CubeMapShaderLOD.Count - 1 do
    if CubeMapShaderLOD.Get(I).MaxDist > Result then
      Result := CubeMapShaderLOD.Get(I).MaxDist;
end;
{ @end $80C370 }

{ @routine $80C3FC TXDecalManager_SetShaderLODListMaxDist }
procedure TXDecalManager.SetShaderLODListMaxDist(Value: Single);
var
  I: Integer;
begin
  for I := 0 to DefaultShaderLOD.Count - 1 do
    DefaultShaderLOD.Get(I).SetMaxDist(Value);
  DefaultShaderLOD.CalcMinMax;
  for I := 0 to CubeMapShaderLOD.Count - 1 do
    CubeMapShaderLOD.Get(I).SetMaxDist(Value);
  CubeMapShaderLOD.CalcMinMax;
end;
{ @end $80C3FC }

{ @routine $80C46C TXDecalManager_Create }
constructor TXDecalManager.Create;
begin
  inherited Create;
  FDecals := TPersistentObjectList.Create;
  FDecals.ReleaseStorageOnClear := False;
  NextDecalIndex := 0;
  Map := nil;
  DefaultShaderLOD := TXShaderLODList.Create;
  with DefaultShaderLOD.Add do
  begin
    ShaderID := -5;
    ShaderIDIM := -2;
    MatDisableInIMMode := True;
    NoRenderInIMMode := True;
    SetMinDist(0);
    SetMaxDist(50);
  end;
  DefaultShaderLOD.CalcMinMax;
  CubeMapShaderLOD := TXShaderLODList.Create;
  with CubeMapShaderLOD.Add do
  begin
    ShaderID := -6;
    ShaderIDIM := -2;
    MatDisableInIMMode := True;
    NoRenderInIMMode := True;
    SetMinDist(0);
    SetMaxDist(50);
  end;
  CubeMapShaderLOD.CalcMinMax;
  CreateShaderAssets;
end;
{ @end $80C46C }

{ @routine $80C564 TXDecalManager_Destroy }
destructor TXDecalManager.Destroy;
begin
  if Assigned(Collection) then
  begin
    Collection.Clear;
    Collection.Manager := nil;
  end;
  Clear;
  FDecals.Free;
  DefaultShaderLOD.Free;
  CubeMapShaderLOD.Free;
  DestroyShaderAssets;
  inherited Destroy;
end;
{ @end $80C564 }

{ @routine $80C5C4 TXDecalManager_Clear }
procedure TXDecalManager.Clear;
begin
  FDecals.Clean;
end;
{ @end $80C5C4 }

function TXDecalManager.Add(Decal: TXDecal): Integer;
begin
  Result := -1;
  if Assigned(Decal) then
  begin
    Decal.Manager := Self;
    Result := FDecals.Add(Decal);
    Inc(NextDecalIndex);
  end;
end;

{ @routine $80C5D0 TXDecalManager_AddNewDecal }
function TXDecalManager.AddNewDecal: TXDecal;
begin
  Result := nil;
  if Assigned(Scene) then
  begin
    Result := TXDecal(Scene.AddNewChild(TXDecal));
    if Assigned(Result) then
    begin
      Result.Manager := Self;
      Result.FName := IntToStr(NextDecalIndex);
      Inc(NextDecalIndex);
      FDecals.Add(Result);
      if Assigned(Collection) then
      begin
        Result.Material.SetMaterialLibrary(Collection.MaterialLibraryInterface.MaterialLibrary);
        Result.HeightField := Collection.HeightField;
        Result.SeasonChanged;
      end;
    end;
  end;
end;
{ @end $80C5D0 }

{ @routine $80C680 TXDecalManager_AddNewDecalByName }
function TXDecalManager.AddNewDecal(Name: AnsiString): TXDecal; // @identity AddNewDecalByName
begin
  Result := nil;
  if Assigned(Scene) and Assigned(Collection) then
  begin
    Result := Collection.AddNewDecal(Scene, Name);
    if Result <> nil then
    begin
      Result.Manager := Self;
      Result.FName := IntToStr(NextDecalIndex);
      Inc(NextDecalIndex);
      FDecals.Add(Result);
      Result.SeasonChanged;
    end;
  end;
end;
{ @end $80C680 }

function TXDecalManager.AddNewDecal(Index: Integer): TXDecal;
begin
  Result := nil;
  if Assigned(Scene) and Assigned(Collection) then
  begin
    Result := Collection.AddNewDecal(Scene, Index);
    if Result <> nil then
    begin
      Result.Manager := Self;
      Result.FName := IntToStr(NextDecalIndex);
      Inc(NextDecalIndex);
      FDecals.Add(Result);
      Result.SeasonChanged;
    end;
  end;
end;

{ @routine $80C728 TXDecalManager_AddNewDecalWithParent }
function TXDecalManager.AddNewDecal(Parent: TOSWBaseSceneObject; Name: AnsiString): TXDecal; // @identity AddNewDecalWithParent
begin
  Result := nil;
  if Assigned(Parent) and Assigned(Collection) then
  begin
    Result := Collection.AddNewDecal(Parent, Name);
    if Result <> nil then
    begin
      Result.Manager := Self;
      Result.FName := IntToStr(NextDecalIndex);
      Inc(NextDecalIndex);
      FDecals.Add(Result);
      Result.SeasonChanged;
    end;
  end;
end;
{ @end $80C728 }

function TXDecalManager.AddNewDecal(Parent: TOSWBaseSceneObject; Index: Integer): TXDecal;
begin
  Result := nil;
  if Assigned(Parent) and Assigned(Collection) then
  begin
    Result := Collection.AddNewDecal(Parent, Index);
    if Result <> nil then
    begin
      Result.Manager := Self;
      Result.FName := IntToStr(NextDecalIndex);
      Inc(NextDecalIndex);
      FDecals.Add(Result);
      Result.SeasonChanged;
    end;
  end;
end;

{ @routine $80C7D0 TXDecalManager_DeleteDecalAndFreeObject }
procedure TXDecalManager.DeleteDecalAndFree(Value: TXDecal); // @identity DeleteDecalAndFreeObject
begin
  DeleteDecalAndFree(FDecals.IndexOf(Value));
end;
{ @end $80C7D0 }

{ @routine $80C7EC TXDecalManager_DeleteDecalAndFree }
procedure TXDecalManager.DeleteDecalAndFree(Index: Integer);
begin
  if (Index >= 0) and (Index < FDecals.Count) then
  begin
    TXDecal(FDecals.List^[Index]).Manager := nil;
    TXDecal(FDecals.List^[Index]).Free;
    FDecals.Delete(Index);
  end;
end;
{ @end $80C7EC }

{ @routine $80C824 TXDecalManager_DeleteDecalObject }
procedure TXDecalManager.DeleteDecal(Value: TXDecal); // @identity DeleteDecalObject
begin
  DeleteDecal(FDecals.IndexOf(Value));
end;
{ @end $80C824 }

{ @routine $80C840 TXDecalManager_DeleteDecal }
procedure TXDecalManager.DeleteDecal(Index: Integer);
begin
  if (Index >= 0) and (Index < FDecals.Count) then
    FDecals.Delete(Index);
end;
{ @end $80C840 }

{ @routine $80C858 TXDecalManager_GetDecalByIndex }
function TXDecalManager.GetDecal(Index: Integer): TXDecal; // @identity GetDecalByIndex
begin
  if (Index >= 0) and (Index < FDecals.Count) then Result := TXDecal(FDecals.List^[Index])
  else Result := nil;
end;
{ @end $80C858 }

{ @routine $80C874 TXDecalManager_GetDecalByName }
function TXDecalManager.GetDecal(Name: AnsiString): TXDecal; // @identity GetDecalByName
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetDecalCount - 1 do
    if SameText(TXDecal(FDecals.List^[I]).FName, Name) then
    begin
      Result := TXDecal(FDecals.List^[I]);
      Break;
    end;
end;
{ @end $80C874 }

{ @routine $80C904 TXDecalManager_GetDecal }
function TXDecalManager.GetDecal(Name, LibMaterialName: AnsiString): TXDecal;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to GetDecalCount - 1 do
    if ((Name = '') or SameText(TXDecal(FDecals.List^[I]).FName, Name)) and
       ((LibMaterialName = '') or SameText(TXDecal(FDecals.List^[I]).Material.LibMaterialName, LibMaterialName)) then
    begin
      Result := TXDecal(FDecals.List^[I]);
      Break;
    end;
end;
{ @end $80C904 }

{ @routine $80C9CC TXDecalManager_GetDecalIndex }
function TXDecalManager.GetDecalIndex(Value: TXDecal): Integer;
begin
  Result := FDecals.IndexOf(Value);
end;
{ @end $80C9CC }

{ @routine $80C9D8 TXDecalManager_SetDecalCollection }
procedure TXDecalManager.SetDecalCollection(Value: TXDecalCollection);
begin
  Collection := Value;
  Collection.Manager := Self;
end;
{ @end $80C9D8 }

{ @routine $80C9E4 TXDecalManager_SetParent }
procedure TXDecalManager.SetParent(Value: TOSWBaseSceneObject);
begin
  Scene := Value;
end;
{ @end $80C9E4 }

{ @routine $80C9E8 TXDecalManager_SeasonChanged }
procedure TXDecalManager.SeasonChanged;
var
  Index: Integer;
begin
  for Index := 0 to GetDecalCount - 1 do
    TXDecal(FDecals.List^[Index]).SeasonChanged;
end;
{ @end $80C9E8 }

procedure TXDecalManager.Assign(Source: TXDecalManager);
begin
  if Assigned(Source) then
  begin
    FDecals.Assign(Source.FDecals);
    Collection := Source.Collection;
    FMap := Source.FMap;
  end;
end;

{ @routine $80CA14 TXDecalManager_GetDecalCount }
function TXDecalManager.GetDecalCount: Integer;
begin
  Result := FDecals.Count;
end;
{ @end $80CA14 }

procedure TXDecalManager.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $80CA1C TXDecalManager_LoadFromBinStream }
procedure TXDecalManager.LoadFromBinStream(Stream: TStream);
var
  I, Count: Integer;
  Decal: TXDecal;
begin
  Clear;
  Stream.Read(Count, SizeOf(Count));
  for I := 0 to Count - 1 do
  begin
    Decal := AddNewDecal;
    Decal.LoadFromBinStream(Stream);
  end;
  Stream.Read(NextDecalIndex, SizeOf(NextDecalIndex));
end;
{ @end $80CA1C }

procedure TXDecalManager.SaveToBinFile(const FileName: AnsiString);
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

{ @routine $80CA70 TXDecalManager_SaveToBinStream }
procedure TXDecalManager.SaveToBinStream(Stream: TStream);
var
  Count, I: Integer;
begin
  Count := 0;
  for I := 0 to GetDecalCount - 1 do
    if GetDecal(I).Tag = 0 then Inc(Count);
  Stream.Write(Count, SizeOf(Count));
  for I := 0 to GetDecalCount - 1 do
    if GetDecal(I).Tag = 0 then GetDecal(I).SaveToBinStream(Stream);
  Stream.Write(NextDecalIndex, SizeOf(NextDecalIndex));
end;
{ @end $80CA70 }

// @unit-initialization $80CB38
// @unit-finalization $80CB08
initialization
end.
