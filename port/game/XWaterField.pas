unit XWaterField;

{$I oc3.inc}

{ Port of the native unit XWaterField (0x0073AAC8..0x0073BAEC): rectangular water surfaces of the map.
  TXWaterField (VMT 0x73A944, parent OSWScene.TOSWBaseSceneObject, instance size 0xB0, no published
  properties) and its list TXWaterFields (VMT 0x73AA8C, size 0x10; held by TXMap +$24). There is no type
  skeleton for this unit: fields follow the installed code of decomp/game-g/cossacks.exe; bodies are from
  this repository's decomp/ recovery carriers, checked against the disassembly. Native 32-bit offsets are
  given as comments.
  Virtual slots of TXWaterField: $2C Create 0x73AB88, $58 AxisAlignedBoundingBox 0x73B520,
  $98 DoRender 0x73AC90.
  Binary format (map files, Sub_0073BA20 / Sub_0073BA74): field count (32-bit), then per field the name
  (32-bit length + characters), Height (+$A4), Width (+$A8), position Y, X, Z (Single each). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWScene, OSWTexture, XWater,
  XSpacePartition;

type
  TXWaterFields = class;

  TXWaterField = class(TOSWBaseSceneObject)
  public   { PORT: fields read by other units (XPattern, XDScriptProject) }
    FFieldA0: AnsiString;                        { A0 name }
    FFieldA4: Single;                            { A4 extent along Z (height) }
    FFieldA8: Single;                            { A8 extent along X (width) }
    FOwnerList: TXWaterFields;                   { AC }
  public
    constructor Create(AOwner: TComponent); override;                               { 0x73AB88 }
    destructor Destroy; override;                                                   { 0x73AC54 }
    procedure Sub_0073AAC8(Value: Single);                                          { SetHeight (+A4) }
    procedure Sub_0073AB0C(Value: Single);                                          { SetWidth (+A8) }
    procedure Sub_0073AB50(Value: Single);                                          { SetLevel (position Y) }
    function Sub_0073AB78: Single;                                                  { GetLevel (position Y) }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x73AC90 DoRender }
    function Sub_004CA6AC: TAABB; override;                                         { 0x73B520 AxisAlignedBoundingBox }
    procedure Sub_0073B57C(X1, Z1, X2, Z2: Single);                                 { SetRect }
    function Sub_0073B5E8(X, Z: Single): Boolean;                                   { point inside the rectangle }
    function Sub_0073B660: Single;                                                  { water level (with the manager offset) }
    function Sub_0073B6A8: TXWaterManager;                                          { water manager of the owner list }
    procedure Sub_0073B6BC(Stream: TStream);                                        { SaveToStream }
    procedure Sub_0073B734(Stream: TStream);                                        { LoadFromStream }
    property Field44: TOSWCoordinates read FPosition;
    property FieldA0: AnsiString read FFieldA0 write FFieldA0;
    property FieldA4: Single read FFieldA4 write Sub_0073AAC8;
    property FieldA8: Single read FFieldA8 write Sub_0073AB0C;
    property OwnerList: TXWaterFields read FOwnerList write FOwnerList;
  end;

  TXWaterFields = class(TObject)
  public   { PORT: fields set by XMap (TXMap.Create) }
    FList: TPersistentObjectList;                { 04 }
    FSpacePartition: TXSpacePartition;           { 08 }
    FWaterManager: TXWaterManager;               { 0C }
  public
    constructor Create;                                                             { 0x73B828 }
    destructor Destroy; override;                                                   { 0x73B878 }
    procedure Sub_0073B8AC;                                                         { Clear }
    function Sub_0073B8DC: Integer;                                                 { Count }
    function Sub_0073B8E4: TXWaterField;                                            { Add }
    procedure Sub_0073B970(Index: Integer);                                         { Delete }
    function Sub_0073B9A8(const AName: AnsiString): Integer;                        { IndexOf (name) }
    function Sub_0073B9F8(Index: Integer): TXWaterField;                            { Items }
    procedure Sub_0073BA20(Stream: TStream);                                        { SaveToStream }
    procedure Sub_0073BA74(Stream: TStream);                                        { LoadFromStream }
    property List: TPersistentObjectList read FList;
    property SpacePartition: TXSpacePartition read FSpacePartition write FSpacePartition;
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager;
  end;

implementation

uses
  OSWOpenGL, OSWGeometry, ValueReader, XWaterShader, XRenderPool, XBaseActor;

const
  cHalf: Single = 0.5;                         { 0x0073B51C / 0x0073B578 / 0x0073B5E4 / 0x0073B65C }

{ TXWaterField }

{ 0x73AB88 }
constructor TXWaterField.Create(AOwner: TComponent);
begin
  inherited Create(nil);                       // the native passes no owner (xor edx, edx)
  FFieldA0 := Format('WaterField%d', [Sub_004CB730]);
  FFieldA8 := 1;
  FFieldA4 := 1;
end;

{ 0x73AC54 }
destructor TXWaterField.Destroy;
begin
  if FOwnerList <> nil then
    FOwnerList.FList.Sub_0089E038(Self);
  inherited Destroy;
end;

{ 0x73AAC8 }
procedure TXWaterField.Sub_0073AAC8(Value: Single);
var
  Child: TObject;
begin
  if Value = FFieldA4 then Exit;
  FFieldA4 := Value;
  Child := FTagObject;
  if Child is TXSpaceChild then
    TXSpaceChild(Child).UpdateSectors;
end;

{ 0x73AB0C }
procedure TXWaterField.Sub_0073AB0C(Value: Single);
var
  Child: TObject;
begin
  if Value = FFieldA8 then Exit;
  FFieldA8 := Value;
  Child := FTagObject;
  if Child is TXSpaceChild then
    TXSpaceChild(Child).UpdateSectors;
end;

{ 0x73AB50 }
procedure TXWaterField.Sub_0073AB50(Value: Single);
begin
  if Value <> FPosition.FCoords[1] then
    FPosition.Sub_00890D34(1, Value);
end;

{ 0x73AB78 }
function TXWaterField.Sub_0073AB78: Single;
begin
  Result := FPosition.FCoords[1];
end;

{ 0x73AC90: two triangles of the rectangle at the water level; texture coordinates by the shader's
  scale (custom texture coordinates), by multitexture units 0..2, or plain. }
procedure TXWaterField.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
type
  { PORT: the native passes the 2-float texture point to glMultiTexCoord3fvARB as well; the third float it
    reads is the next stack slot (the custom scale, unset in that branch). }
  TTexPoint3 = packed record
    P: TTexPoint;
    R: Single;
  end;
var
  Water: TXWaterManager;
  Level, X, Z, Scale: Single;
  V: TAffineVector;
  T: TTexPoint3;
  Custom: Boolean;

  procedure CornerXZ(SignX, SignZ: Integer);
  begin
    if SignX < 0 then
      X := FPosition.FCoords[0] - FFieldA8 * cHalf
    else
      X := FFieldA8 * cHalf + FPosition.FCoords[0];
    if SignZ < 0 then
      Z := FPosition.FCoords[2] - FFieldA4 * cHalf
    else
      Z := FFieldA4 * cHalf + FPosition.FCoords[2];
    V := Sub_004A2188(X, Level, Z);
  end;

  procedure ShaderVertex(SignX, SignZ: Integer);
  begin
    CornerXZ(SignX, SignZ);
    if Custom then
    begin
      T.P := Sub_004A2130(X * Scale, Z * Scale);
      glTexCoord2fv(@T.P);
    end;
    glVertex3fv(@V);
  end;

  { Units 0 and 1 take the 2-float point with the 2fv entry (First) or the 3fv entry; unit 2 the vertex. }
  procedure MultiVertex(SignX, SignZ: Integer; First: Boolean);
  begin
    CornerXZ(SignX, SignZ);
    T.P := Sub_004A2130(X, Z);
    if First then
    begin
      glMultiTexCoord2fvARB(GL_TEXTURE0_ARB, @T);
      glMultiTexCoord2fvARB(GL_TEXTURE1_ARB, @T);
    end
    else
    begin
      glMultiTexCoord3fvARB(GL_TEXTURE0_ARB, @T);
      glMultiTexCoord3fvARB(GL_TEXTURE1_ARB, @T);
    end;
    glMultiTexCoord3fvARB(GL_TEXTURE2_ARB, @V);
    glVertex3fv(@V);
  end;

  procedure PlainVertex(SignX, SignZ: Integer);
  begin
    CornerXZ(SignX, SignZ);
    T.P := Sub_004A2130(X, Z);
    glTexCoord2fv(@T.P);
    glVertex3fv(@V);
  end;

begin
  Water := Sub_0073B6A8;
  if rci.ignoreMaterials or (Water = nil) then Exit;
  Level := Sub_0073B660;
  Water.Sub_00851CD8;
  Scale := 0;
  T.R := 0;
  if TXWaterShader(Water.Shader).Sub_0085600C then
  begin
    Custom := TXWaterShader(Water.Shader).CustomTexCoord;
    Scale := TXWaterShader(Water.Shader).CustomTexCoordScale;
    T.R := Scale;
    ShaderVertex(-1, -1);
    ShaderVertex(-1, 1);
    ShaderVertex(1, -1);
    ShaderVertex(1, -1);
    ShaderVertex(-1, 1);
    ShaderVertex(1, 1);
  end
  else if GL_ARB_multitexture then
  begin
    MultiVertex(-1, -1, True);
    MultiVertex(-1, 1, False);
    MultiVertex(1, -1, True);
    MultiVertex(1, -1, True);
    MultiVertex(-1, 1, False);
    MultiVertex(1, 1, False);
  end
  else
  begin
    PlainVertex(-1, -1);
    PlainVertex(-1, 1);
    PlainVertex(1, -1);
    PlainVertex(1, -1);
    PlainVertex(-1, 1);
    PlainVertex(1, 1);
  end;
  Inc(XBaseActor.G008F61FC, 2);
  Inc(XSpacePartition.vXSPCounter704);
  Inc(XSpacePartition.vXSPWaterReflectionCount);  // PORT: native global 0x8FAB8C of XWater (pointer 0x8FCBE4)
end;

{ 0x73B520 }
function TXWaterField.Sub_004CA6AC: TAABB;
var
  W, L, H: Single;
  V: TVector;
begin
  W := FFieldA8 * cHalf;
  L := Sub_0073B660;
  H := FFieldA4 * cHalf;
  V := Sub_004A21E8(W, L, H, 0);
  Sub_004C4ED0(Result, V);
end;

{ 0x73B57C }
procedure TXWaterField.Sub_0073B57C(X1, Z1, X2, Z2: Single);
begin
  FFieldA8 := Abs(X1 - X2);
  FFieldA4 := Abs(Z1 - Z2);
  FPosition.Sub_00890D34(0, (X1 + X2) * cHalf);
  FPosition.Sub_00890D34(2, (Z1 + Z2) * cHalf);
end;

{ 0x73B5E8 }
function TXWaterField.Sub_0073B5E8(X, Z: Single): Boolean;
var
  P: TOSWCoordinates;
begin
  P := FPosition;
  Result := False;
  if P.FCoords[0] - FFieldA8 * cHalf > X then Exit;
  if FFieldA8 * cHalf + FPosition.FCoords[0] < X then Exit;
  if P.FCoords[2] - FFieldA4 * cHalf > Z then Exit;
  Result := FFieldA4 * cHalf + P.FCoords[2] >= Z;
end;

{ 0x73B660 }
function TXWaterField.Sub_0073B660: Single;
var
  Offset: Single;
begin
  if Sub_0073B6A8 <> nil then
  begin
    Offset := Sub_0073B6A8.Sub_00851CB8;
    Result := Sub_0073AB78 + Offset;
  end
  else
    Result := Sub_0073AB78;
end;

{ 0x73B6A8 }
function TXWaterField.Sub_0073B6A8: TXWaterManager;
begin
  if FOwnerList <> nil then
    Result := FOwnerList.FWaterManager
  else
    Result := nil;
end;

{ 0x73B6BC }
procedure TXWaterField.Sub_0073B6BC(Stream: TStream);
begin
  if Stream = nil then Exit;
  ValueReader.Sub_00846A88(Stream, FFieldA0);
  Stream.Write(FFieldA4, 4);
  Stream.Write(FFieldA8, 4);
  Stream.Write(FPosition.FCoords[1], 4);
  Stream.Write(FPosition.FCoords[0], 4);
  Stream.Write(FPosition.FCoords[2], 4);
end;

{ 0x73B734 }
procedure TXWaterField.Sub_0073B734(Stream: TStream);
var
  F: Single;
begin
  if Stream = nil then Exit;
  Sub_0073B57C(0, 0, -1, -1);
  FFieldA0 := ValueReader.Sub_00846A44(Stream);
  Stream.Read(FFieldA4, 4);
  Stream.Read(FFieldA8, 4);
  Stream.Read(F, 4);
  Sub_0073AB50(F);
  Stream.Read(F, 4);
  FPosition.Sub_00890D34(0, F);
  Stream.Read(F, 4);
  FPosition.Sub_00890D34(2, F);
end;

{ TXWaterFields }

{ 0x73B828 }
constructor TXWaterFields.Create;
begin
  inherited Create;
  FList := TPersistentObjectList.Create;
  FSpacePartition := nil;
  FWaterManager := nil;
end;

{ 0x73B878 }
destructor TXWaterFields.Destroy;
begin
  Sub_0073B8AC;
  FList.Free;
  inherited Destroy;
end;

{ 0x73B8AC }
procedure TXWaterFields.Sub_0073B8AC;
var
  I: Integer;
begin
  for I := FList.Count - 1 downto 0 do
    FList.Sub_0089DF30(I).Free;
  FList.Clear;
end;

{ 0x73B8DC }
function TXWaterFields.Sub_0073B8DC: Integer;
begin
  Result := FList.Count;
end;

{ 0x73B8E4 }
function TXWaterFields.Sub_0073B8E4: TXWaterField;
var
  Level: Single;
  Item: TXRenderPoolItem;
  Water: TXWaterManager;
begin
  Result := nil;
  if FSpacePartition = nil then Exit;
  Result := TXWaterField.Create(nil);
  FSpacePartition.Sub_004C9E8C(Result);
  if Result = nil then Exit;
  Result.FOwnerList := Self;
  Water := FWaterManager;
  Level := Water.Sub_00852264;
  Item := TXRenderPoolCollection(FSpacePartition.SortedPool).Sub_00545E0C(Water, nil, 0, Level,
    FSpacePartition.PoolRenderWater);
  TXSpaceChild(Result.FTagObject).NearPoolItem := Item;
  Item.Order := 100;
  FWaterManager.Member1122 := Item;
  FList.Sub_0089DD90(Result);
end;

{ 0x73B970 }
procedure TXWaterFields.Sub_0073B970(Index: Integer);
var
  Obj: TObject;
begin
  if (Index < 0) or (Index >= FList.Count) then Exit;
  Obj := FList.Sub_0089DF30(Index);
  FList.Sub_0089DE54(Index);
  Obj.Destroy;
end;

{ 0x73B9A8 }
function TXWaterFields.Sub_0073B9A8(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Sub_0073B8DC - 1 do
    if SameText(Sub_0073B9F8(I).FFieldA0, AName) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x73B9F8 }
function TXWaterFields.Sub_0073B9F8(Index: Integer): TXWaterField;
begin
  if (Index >= 0) and (Index < Sub_0073B8DC) then
    Result := TXWaterField(FList.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x73BA20 }
procedure TXWaterFields.Sub_0073BA20(Stream: TStream);
var
  N, I: LongInt;
begin
  if Stream = nil then Exit;
  N := Sub_0073B8DC;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_0073B9F8(I).Sub_0073B6BC(Stream);
end;

{ 0x73BA74 }
procedure TXWaterFields.Sub_0073BA74(Stream: TStream);
var
  N, I: LongInt;
begin
  if Stream = nil then Exit;
  Sub_0073B8AC;
  Stream.Read(N, 4);
  for I := 1 to N do
    Sub_0073B8E4.Sub_0073B734(Stream);
end;

end.
