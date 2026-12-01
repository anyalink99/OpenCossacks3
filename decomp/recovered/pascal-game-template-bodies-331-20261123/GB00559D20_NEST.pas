unit GB00559D20_NEST;
{ OSWFileObj (GLScene GLFileOBJ port): TOSWOBJVectorFile.LoadFromStream (0x55A0EC; accepted in pascal-model-assets
  as C3OBJModel with the material allocation behind a native boundary) with its nested GetOrAllocateMaterial
  (0x559D20) written out over the OSW material classes:
    TOSWBaseMesh (VMT 0x4F6C38, class reference cell 0x4F6BEC)  MaterialLibrary +AC, IgnoreMissingTextures +C6
    TOSWMaterialLibrary (VMT 0x4E90B0)  Materials +34 (RTTI)
    TOSWLibMaterials (VMT 0x4E8FF8)     GetLibMaterialByName 0x4F0D48, Add 0x4F0C24
    TOSWLibMaterial (VMT 0x4E8DCC)      Name +10 (SetName 0x4F0798), Material +18 (RTTI)
    TOSWMaterial (VMT 0x4E8AC4)         FrontProperties +18, BlendingMode +20 (RTTI)
    TOSWFaceProperties (VMT 0x4E869C)   Ambient/Diffuse/Specular/Emission +18..+24, PolygonMode +28, Shininess +29
    TOSWColor (VMT 0x4E6CF0)            Red..Alpha index 0..3 read FColor[i] (+18..+24), SetColorComponent 0x4E9A9C
    TOSWTexture (VMT 0x4E7EA8)          TextureMode +1C, Disabled +23, Image +24 (RTTI)
    TOSWTextureImage (VMT 0x4E6F54)     LoadFromFile = virtual slot 9 (0x4EA144, calls FOnTextureNeeded)
    TOSWMTLFile (VMT 0x5589C8, cell 0x55897C) = class(TStringList): Prepare, MaterialStringProperty,
                                        MaterialVectorProperty
    ETexture (VMT 0x4E9230, cell 0x4E91E4)
  Class references of is/Create/on-E are named TC<vmtSelfPtr cell> (the d7-vmt-anyreg-v1 convention). }
{$G+}
interface
uses Classes, SysUtils, GC00559D20_NEST;

type
  TVector = array[0..3] of Single;
  TAffineVector = array[0..2] of Single;
  TColorVector = GC00559D20_NEST.TColorVector;
  PColorVector = ^TColorVector;

  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, size $18) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor Create(AOwner: TPersistent); virtual; abstract;   { slot 3  0x890780 }
    procedure NotifyChange(Sender: TObject); virtual; abstract;    { slot 4  0x8907BC }
  end;

  { OSWTexture.TOSWColor (size $2C) }
  TOSWColor = class(TOSWUpdateAbleObject)
  private
    FColor: TColorVector;                   { 18 }
    FPDefaultColor: PColorVector;           { 28 }
  public
    procedure dep_004E9A90(const aColor: TColorVector);            { SetColor }
    procedure dep_004E9A9C(Index: Integer; Value: Single);         { SetColorComponent }
    property Color: TColorVector read FColor write dep_004E9A90;
    property Red: Single index 0 read FColor[0] write dep_004E9A9C;
    property Green: Single index 1 read FColor[1] write dep_004E9A9C;
    property Blue: Single index 2 read FColor[2] write dep_004E9A9C;
    property Alpha: Single index 3 read FColor[3] write dep_004E9A9C;
  end;

  TPolygonMode = (pmFill, pmLines, pmPoints);
  TShininess = 0..128;

  { OSWTexture.TOSWFaceProperties (size $2C) }
  TOSWFaceProperties = class(TOSWUpdateAbleObject)
  private
    FAmbient, FDiffuse, FSpecular, FEmission: TOSWColor;   { 18, 1C, 20, 24 }
    FPolygonMode: TPolygonMode;             { 28 }
    FShininess: TShininess;                 { 29 }
  public
    procedure dep_004EA064(const Value: TShininess);                { SetShininess }
    property Ambient: TOSWColor read FAmbient;
    property Diffuse: TOSWColor read FDiffuse;
    property Specular: TOSWColor read FSpecular;
    property Emission: TOSWColor read FEmission;
    property Shininess: TShininess read FShininess write dep_004EA064;
  end;

  { OSWTexture.TOSWTextureImage (size $28) }
  TTextureNeededEvent = procedure(Sender: TObject; var TextureFileName: string) of object;
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  private
    FOwnerTexture: TPersistent;             { 18 }
    FOnTextureNeeded: TTextureNeededEvent;  { 20 }
  public
    function dep_004EA0C4: string; virtual;                       { slot 5 }
    function GetHeight: Integer; virtual; abstract;               { slot 6 }
    function GetWidth: Integer; virtual; abstract;                { slot 7 }
    function GetDepth: Integer; virtual; abstract;                { slot 8 }
    procedure LoadFromFile(const FileName: string); virtual; abstract;  { slot 9  0x4EA144 }
  end;

  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace);

  { OSWTexture.TOSWTexture (size $E0): fields up to Image }
  TOSWTexture = class(TOSWUpdateAbleObject)
  private
    FTextureHandle: TObject;                { 18 }
    FTextureMode: TOSWTextureMode;          { 1C }
    FTextureWrap: Byte;                     { 1D }
    F1E: Byte;                              { 1E  not identified }
    FTextureFormat: Byte;                   { 1F }
    FMinFilter: Byte;                       { 20 }
    FMagFilter: Byte;                       { 21 }
    FChanges: Byte;                         { 22 }
    FDisabled: Boolean;                     { 23 }
    FImage: TOSWTextureImage;               { 24 }
  public
    procedure dep_004EC114(const Value: TOSWTextureMode);         { SetTextureMode }
    procedure dep_004EC124(const Value: Boolean);                 { SetDisabled }
    property Image: TOSWTextureImage read FImage;
    property TextureMode: TOSWTextureMode read FTextureMode write dep_004EC114;
    property Disabled: Boolean read FDisabled write dep_004EC124;
  end;

  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TMaterialOption = (moIgnoreFog, moNoLighting);
  TMaterialOptions = set of TMaterialOption;

  { OSWTexture.TOSWMaterial (size $4C): fields up to BlendingMode }
  TOSWMaterial = class(TOSWUpdateAbleObject)
  private
    FFrontProperties: TOSWFaceProperties;   { 18 }
    FBackProperties: TOSWFaceProperties;    { 1C }
    FBlendingMode: TBlendingMode;           { 20 }
  public
    procedure dep_004EF134(const Value: TBlendingMode);           { SetBlendingMode }
    procedure dep_004EF140(const Value: TMaterialOptions);        { SetMaterialOptions }
    function dep_004EF158: TOSWTexture;                           { GetTexture }
    property FrontProperties: TOSWFaceProperties read FFrontProperties;
    property BlendingMode: TBlendingMode read FBlendingMode write dep_004EF134;
    property MaterialOptions: TMaterialOptions write dep_004EF140;
    property Texture: TOSWTexture read dep_004EF158;
  end;

  { OSWTexture.TOSWLibMaterial (size $84): fields up to Material }
  TOSWLibMaterial = class(TCollectionItem)
  private
    FUserList: TList;                       { 0C }
    FName: string;                          { 10 }
    FNameHashKey: Integer;                  { 14 }
    FMaterial: TOSWMaterial;                { 18 }
  public
    procedure dep_004F0798(const Value: string);                  { SetName }
    property Name: string read FName write dep_004F0798;
    property Material: TOSWMaterial read FMaterial;
  end;

  { OSWTexture.TOSWLibMaterials (size $1C) }
  TOSWLibMaterials = class(TOwnedCollection)
  public
    function dep_004F0C24: TOSWLibMaterial;                       { Add }
    function dep_004F0D48(const AName: string): TOSWLibMaterial;  { GetLibMaterialByName }
  end;

  { OSWScene / OSWObjects scene-object chain (wave 5 CL3 fields, accepted in round 329) }
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual; abstract;   { 12 }
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual; abstract;                    { 13 }
  end;

  { OSWTexture.TOSWMaterialLibrary (size $54): fields up to Materials }
  TOSWMaterialLibrary = class(TOSWCadenceAbleComponent)
  private
    FDoNotClearMaterialsOnLoad: Boolean;    { 30 }
    FMaterials: TOSWLibMaterials;           { 34 }
  public
    property Materials: TOSWLibMaterials read FMaterials;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;   { 30, 34 }
    FLocalMatrix: PMatrix;                          { 38 }
    FObjectStyle: TOSWObjectStyles;                 { 3C }
    FListHandle: TObject;                           { 40 }
    FPosition: TObject;                             { 44 }
    FDirection, FUp: TObject;                       { 48, 4C }
    FScaling: TObject;                              { 50 }
    FChanges: TObjectChanges;                       { 54 }
    FParent: TOSWBaseSceneObject;                   { 58 }
    FScene: TComponent;                             { 5C }
    FChildren: TObject;                             { 60 }
    FVisible: Boolean;                              { 64 }
    FUpdateCount: Integer;                          { 68 }
    FShowAxes: Boolean;                             { 6C }
    FRotation: TObject;                             { 70 }
    FIsCalculating: Boolean;                        { 74 }
    FObjectsSorting: TOSWObjectsSorting;            { 75 }
    FVisibilityCulling: TOSWVisibilityCulling;      { 76 }
    FOnProgress: TOSWProgressEvent;                 { 78 }
    FOnTransformationChanged: TNotifyEvent;         { 80 }
    FOnStructureChanged: TNotifyEvent;              { 88 }
    FGLBehaviours: TObject;                         { 90 }
    FGLObjectEffects: TObject;                      { 94 }
    FTagObject: TObject;                            { 98 }
    FTagFloat: Single;                              { 9C }
  public
    procedure dep_004CC3A4; virtual; abstract;                  { 14  SetVisible }
    procedure dep_004CC3B0; virtual; abstract;                  { 15 }
    procedure dep_004C99A8; virtual; abstract;                  { 16 }
    procedure dep_004CAB0C; virtual; abstract;                  { 17 }
    procedure dep_004C99EC; virtual; abstract;                  { 18 }
    procedure dep_004C9928; virtual; abstract;                  { 19  GetHandle }
    procedure dep_004CA590; virtual; abstract;                  { 20 }
    procedure dep_004CA690; virtual; abstract;                  { 21 }
    procedure dep_004CA6AC; virtual; abstract;                  { 22 }
    procedure dep_004CA740; virtual; abstract;                  { 23 }
    procedure dep_004CA884; virtual; abstract;                  { 24 }
    procedure dep_004CA8F4; virtual; abstract;                  { 25  RayCastIntersect }
    procedure dep_004CA980; virtual; abstract;                  { 26 }
    procedure dep_004C9EE4; virtual; abstract;                  { 27 }
    procedure dep_004C9F04; virtual; abstract;                  { 28 }
    procedure dep_004C9E8C; virtual; abstract;                  { 29 }
    procedure dep_004C9A64; virtual; abstract;                  { 30 }
    procedure dep_004CBBA0; virtual; abstract;                  { 31 }
    procedure dep_004CBC20; virtual; abstract;                  { 32  Remove }
    procedure dep_004CB90C; virtual; abstract;                  { 33 }
    procedure dep_004C99F0; virtual; abstract;                  { 34 }
    procedure dep_004C99F4; virtual; abstract;                  { 35 }
    procedure dep_004C9A0C; virtual; abstract;                  { 36  BuildList }
    procedure dep_004CBD30; virtual; abstract;                  { 37 }
    procedure dep_004CBF58; virtual; abstract;                  { 38 }
    procedure dep_004CBFB4; virtual; abstract;                  { 39 }
    procedure dep_004CB85C; virtual; abstract;                  { 40  StructureChanged }
    procedure dep_004CB948; virtual; abstract;                  { 41 }
    procedure dep_004CB8DC; virtual; abstract;                  { 42  TransformationChanged }
    procedure dep_004CC514; virtual; abstract;                  { 43 }
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;                        { A0 }
    FHint: string;                                  { A4 }
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;

  TMeshNormalsOrientation = (mnoDefault, mnoInvert);

  TOSWMeshObjectList = class(TPersistent)
  end;

  { OSWVectorFileObjects.TOSWBaseMesh (size $DC): fields up to IgnoreMissingTextures (Create 0x509214 sets
    AxisAlignedDimensionsCache[0] +B4, UseMeshMaterials +C4, AutoCentering +C7; MeshObjects +D4 behind the
    virtual getter 0x509C98) }
  TC004F6BEC = class(TOSWSceneObject)
  private
    FNormalsOrientation: TMeshNormalsOrientation;   { A8 }
    FMaterialLibrary: TOSWMaterialLibrary;          { AC }
    FLightmapLibrary: TOSWMaterialLibrary;          { B0 }
    FAxisAlignedDimensionsCache: TVector;           { B4 }
    FUseMeshMaterials: Boolean;                     { C4 }
    FOverlaySkeleton: Boolean;                      { C5 }
    FIgnoreMissingTextures: Boolean;                { C6 }
  public
    procedure dep_00509AAC; virtual; abstract;                  { 44 }
    procedure dep_00509C08; virtual; abstract;                  { 45 }
    procedure dep_00509C6C; virtual; abstract;                  { 46 }
    function dep_00509C98: TOSWMeshObjectList; virtual; abstract;  { 47  GetMeshObjects (FMeshObjects +D4) }
    property MeshObjects: TOSWMeshObjectList read dep_00509C98;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property IgnoreMissingTextures: Boolean read FIgnoreMissingTextures;
  end;

  { OSWTexture.ETexture }
  TC004E91E4 = class(Exception);

  { OSWFileObj.TOSWMTLFile }
  TC0055897C = class(TStringList)
  public
    procedure dep_0055B0CC;                                                       { Prepare }
    function dep_0055B1A8(const MaterialName, PropertyName: string): string;      { MaterialStringProperty }
    function dep_0055B2FC(const MaterialName, PropertyName: string;
      const DefaultValue: TColorVector): TColorVector;                            { MaterialVectorProperty }
  end;

  { OSWApplicationFileIO.TDataFile (size $0C) }
  TOSWDataFile = class(TPersistent)
  private
    FOwner: TPersistent;                            { 04 }
    FResourceName: string;                          { 08 }
  public
    constructor Create(AOwner: TPersistent); virtual; abstract;           { 3 }
    class function Capabilities: Byte; virtual; abstract;                 { 4 }
    function CreateCopy(AOwner: TPersistent): TOSWDataFile; virtual; abstract;  { 5 }
    procedure LoadFromFile(const FileName: string); virtual; abstract;    { 6 }
    procedure SaveToFile(const FileName: string); virtual; abstract;      { 7 }
    procedure LoadFromStream(Stream: TStream); virtual; abstract;         { 8 }
  end;

  { OSWVectorFileObjects.TVectorFile (size $14; Create 0x5091C0 sets the dword at +10 to 1) }
  TOSWVectorFile = class(TOSWDataFile)
  private
    FNormalsOrientation: TMeshNormalsOrientation;   { 0C }
    F10: Integer;                                   { 10  not identified }
  public
    function dep_005091FC: TC004F6BEC;                                            { Owner }
  end;

  { the OSWVectorFileObjects / OSWFileObj classes the parent LoadFromStream uses (parent context: the parent is
    compiled for its frame, which the nested routine reads through [ebp+8]; it is not part of this item's proof).
    Only their members are declared, not their OSW field offsets (GLScene TPersistentObject's interface field and the
    OSW additions to TMeshObject / TOBJFGVertexNormalTexIndexList are not reconstructed here): native offsets are
    Vertices +0C, Normals +10, TexCoords +34, FaceGroups +40, Mode +44 of the mesh object, MaterialName +0C, Name +30,
    PolygonVertices +34 of the face group, Count +08 of the lists }
  TOSWBaseList = class(TPersistent)
  private
    FCount: Integer;
  public
    property Count: Integer read FCount;
  end;

  TOSWAffineVectorList = class(TOSWBaseList)
  public
    function dep_004A9D04(const X, Y, Z: Single): Integer;                       { Add }
  end;

  TOSWIntegerList = class(TOSWBaseList)
  end;

  TOSWFaceGroups = class(TPersistent)
  public
    procedure dep_00509174;                                                      { SortByMaterial }
  end;

  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups);

  { OSWVectorFileObjects.TMeshObject (class reference cell 0x4F5F88) }
  TC004F5F88 = class(TPersistent)
  private
    FName: string;
    FVertices: TOSWAffineVectorList;
    FNormals: TOSWAffineVectorList;
    FTexCoords: TOSWAffineVectorList;
    FFaceGroups: TOSWFaceGroups;
    FMode: TMeshObjectMode;
  public
    constructor dep_004F8E8C(AOwner: TOSWMeshObjectList);                       { CreateOwned }
    property Vertices: TOSWAffineVectorList read FVertices;
    property Normals: TOSWAffineVectorList read FNormals;
    property TexCoords: TOSWAffineVectorList read FTexCoords;
    property FaceGroups: TOSWFaceGroups read FFaceGroups;
    property Mode: TMeshObjectMode read FMode write FMode;
  end;

  TOBJFGMode = (objfgmmPolygons, objfgmmTriangleStrip);

  { OSWFileObj.TOBJFGVertexNormalTexIndexList (VMT 0x558BD8, class reference cell 0x558B8C) }
  TC00558B8C = class(TPersistent)
  private
    FOwner: TOSWFaceGroups;
    FMaterialName: string;
    FName: string;
    FPolygonVertices: TOSWIntegerList;
  public
    constructor dep_00558CBC(AOwner: TOSWFaceGroups);                           { CreateOwned }
    procedure dep_00558D28(VertexIdx, NormalIdx, TexCoordIdx: Integer);         { Add }
    procedure dep_00558D44;                                                     { PolygonComplete }
    procedure dep_00558D5C(AMode: TOBJFGMode);                                  { SetMode }
    property MaterialName: string read FMaterialName write FMaterialName;
    property Name: string read FName write FName;
    property PolygonVertices: TOSWIntegerList read FPolygonVertices;
    property Mode: TOBJFGMode write dep_00558D5C;
  end;

  { OSWFileObj.TOSWOBJVectorFile (VMT 0x558894, size $2C) }
  TOSWOBJVectorFile = class(TOSWVectorFile)
  private
    FSourceStream: TStream;                         { 14 }
    FBuffer: string;                                { 18 }
    FLine: string;                                  { 1C }
    FLineNo: Integer;                               { 20 }
    FEof: Boolean;                                  { 24 }
    FBufPos: Integer;                               { 28 }
  public
    procedure dep_00559384;                                                     { ReadLine }
    procedure dep_005594B8(const Msg: string);                                  { Error }
    procedure dep_005596D4(Mesh: TC004F5F88);                                   { CalcMissingOBJNormals }
    procedure LoadFromStream(aStream: TStream); override;
  end;

function dep_00558AE0(var S: string; Delimiter: Char): string;                   { NextToken }
function dep_004C32FC(const FileName: string; Mode: Word = fmOpenRead + fmShareDenyNone;
  Flags: Integer = 0): TStream;                                                  { CreateFileStream }
function dep_0089A5D4(const S: string; const Default: Extended = 0): Extended;  { StrToFloatDef }

implementation

procedure TOSWColor.dep_004E9A90(const aColor: TColorVector); begin end;
procedure TOSWColor.dep_004E9A9C(Index: Integer; Value: Single); begin end;
procedure TOSWFaceProperties.dep_004EA064(const Value: TShininess); begin end;
function TOSWTextureImage.dep_004EA0C4: string; begin Result := ''; end;
procedure TOSWTexture.dep_004EC114(const Value: TOSWTextureMode); begin end;
procedure TOSWTexture.dep_004EC124(const Value: Boolean); begin end;
procedure TOSWMaterial.dep_004EF134(const Value: TBlendingMode); begin end;
procedure TOSWMaterial.dep_004EF140(const Value: TMaterialOptions); begin end;
function TOSWMaterial.dep_004EF158: TOSWTexture; begin Result := nil; end;
procedure TOSWLibMaterial.dep_004F0798(const Value: string); begin end;
function TOSWLibMaterials.dep_004F0C24: TOSWLibMaterial; begin Result := nil; end;
function TOSWLibMaterials.dep_004F0D48(const AName: string): TOSWLibMaterial; begin Result := nil; end;
procedure TC0055897C.dep_0055B0CC; begin end;
function TC0055897C.dep_0055B1A8(const MaterialName, PropertyName: string): string; begin Result := ''; end;
function TC0055897C.dep_0055B2FC(const MaterialName, PropertyName: string;
  const DefaultValue: TColorVector): TColorVector; begin end;
function TOSWVectorFile.dep_005091FC: TC004F6BEC; begin Result := nil; end;
function TOSWAffineVectorList.dep_004A9D04(const X, Y, Z: Single): Integer; begin Result := 0; end;
procedure TOSWFaceGroups.dep_00509174; begin end;
constructor TC004F5F88.dep_004F8E8C(AOwner: TOSWMeshObjectList); begin end;
constructor TC00558B8C.dep_00558CBC(AOwner: TOSWFaceGroups); begin end;
procedure TC00558B8C.dep_00558D28(VertexIdx, NormalIdx, TexCoordIdx: Integer); begin end;
procedure TC00558B8C.dep_00558D44; begin end;
procedure TC00558B8C.dep_00558D5C(AMode: TOBJFGMode); begin end;
procedure TOSWOBJVectorFile.dep_00559384; begin end;
procedure TOSWOBJVectorFile.dep_005594B8(const Msg: string); begin end;
procedure TOSWOBJVectorFile.dep_005596D4(Mesh: TC004F5F88); begin end;
function dep_00558AE0(var S: string; Delimiter: Char): string; begin Result := ''; end;
function dep_004C32FC(const FileName: string; Mode: Word; Flags: Integer): TStream; begin Result := nil; end;
function dep_0089A5D4(const S: string; const Default: Extended): Extended; begin Result := 0; end;

// LoadFromStream
//
procedure TOSWOBJVectorFile.LoadFromStream(aStream: TStream);
var
   hv : TVector;
   av : TAffineVector;
   mesh : TC004F5F88;
   faceGroup : TC00558B8C;
   faceGroupNames : TStringList;

   procedure ReadHomogeneousVector;
   { Read a vector with a maximum of 4 elements from the current line. }
   var
      i, c : Integer;
      f : String;
   begin
      FillChar(hv, SizeOf(hv), 0);
      i:=0;
      while (FLine<>'') and (i<4) do begin
         f:=dep_00558AE0(FLine, ' ');
         Val(f, hv[i], c);
         if c<>0 then
            dep_005594B8(Format('''%s'' is not a valid floating-point constant.', [f]));
         Inc(i);
      end;
   end;

   procedure ReadAffineVector;
   { Read a vector with a maximum of 3 elements from the current line. }
   var
      i, c : integer;
      f : String;
   begin
      FillChar(av, SizeOf(av), 0);
      i:=0;
      while (FLine<>'') and (i<3) do begin
         f:=dep_00558AE0(FLine, ' ');
         Val(f, av[i], c);
         if c<>0 then
            dep_005594B8(Format('''%s'' is not a valid floating-point constant.', [f]));
         inc(i);
      end;
   end;

   procedure SetCurrentFaceGroup(aName : String; const matlName : String);
   var
      i : Integer;
   begin
      i:=faceGroupNames.IndexOf(aName);
      if i>=0 then begin
         faceGroup:=TC00558B8C(faceGroupNames.Objects[i]);
         if faceGroup.MaterialName<>matlName then begin
            aName:=aName+'-'+matlName;
            i:=faceGroupNames.IndexOf(aName);
            if i>=0 then begin
               faceGroup:=TC00558B8C(faceGroupNames.Objects[i]);
               if faceGroup.MaterialName<>matlName then
                  faceGroup:=nil;
            end;
         end;
      end;

      if (faceGroup=nil) or (faceGroup.Name<>aName)
            or (faceGroup.PolygonVertices.Count>0)
            or (faceGroup.MaterialName<>matlName) then begin
         faceGroup:=TC00558B8C.dep_00558CBC(mesh.FaceGroups);
         faceGroup.FName:=aName;
         faceGroup.Mode:=objfgmmPolygons;
         faceGroup.MaterialName:=matlName;
         faceGroupNames.AddObject(aName, faceGroup);
      end;
   end;

   procedure AddFaceVertex(faceVertices : String);
   var
      s : String;
      vIdx, tIdx, nIdx : Integer;

      function GetIndex(Count : Integer) : Integer;
      begin
         s:=dep_00558AE0(FaceVertices, '/');
         Result:=StrToIntDef(s, 0);
         if Result=0 then
            Result:=-1 // Missing
         else if Result<0 then begin
            { Relative, make absolute. "-1" means last, "-2" second last. }
            Result:=Count+Result
         end else begin
            { Absolute, correct for zero-base. }
            Dec(Result);
         end;
      end;

   begin
      vIdx:=GetIndex(mesh.Vertices.Count);
      tIdx:=GetIndex(mesh.TexCoords.Count);
      nIdx:=GetIndex(mesh.Normals.Count);

      faceGroup.dep_00558D28(vIdx, nIdx, tIdx);
   end;

   procedure ReadFace(const curMtlName : String);
   var
      faceVertices : String;
   begin
      if FLine<>'' then begin
         if not Assigned(FaceGroup) then
            SetCurrentFaceGroup('', curMtlName);
         try
            while FLine<>'' do begin
               faceVertices:=dep_00558AE0(FLine, ' ');
               AddFaceVertex(faceVertices);
            end;
         finally
            FaceGroup.dep_00558D44;
         end;
      end;
   end;

   procedure ReadTriangleStripContinued;
   var
      faceVertices : String;
   begin
      if faceGroup=nil then
         dep_005594B8('q-line without preceding t-line.');
      while FLine<>'' do begin
         FaceVertices:=dep_00558AE0(FLine, ' ');
         AddFaceVertex(FaceVertices);
      end;
   end;

   procedure ReadTriangleStrip;
   begin
      { Start a new Facegroup, mode=triangle strip }
      faceGroup:=TC00558B8C.dep_00558CBC(mesh.FaceGroups);
      faceGroup.Mode:=objfgmmTriangleStrip;
      { The rest is the same as for continuation of a strip. }
      ReadTriangleStripContinued;
   end;

   function GetOrAllocateMaterial(const libName, matName : String) : String;
   var
      fs : TStream;
      objMtl : TC0055897C;
      matLib : TOSWMaterialLibrary;
      libMat : TOSWLibMaterial;
      texName : String;
   begin
      if GetOwner is TC004F6BEC then begin
         // got a linked material library?
         matLib:=TC004F6BEC(GetOwner).MaterialLibrary;
         if Assigned(matLib) then begin
            Result:=matName;
            libMat:=matLib.Materials.dep_004F0D48(matName);
            if not Assigned(libMat) then begin
               // spawn a new material
               libMat:=matLib.Materials.dep_004F0C24;
               libMat.Name:=matName;
               try
                  fs:=dep_004C32FC(libName);
               except
                  fs:=nil;
               end;
               if Assigned(fs) then begin
                  objMtl:=TC0055897C.Create;
                  try
                     objMtl.LoadFromStream(fs);
                     objMtl.dep_0055B0CC;
                     // setup material colors
                     with libMat.Material.FrontProperties do begin
                        Ambient.Color:=objMtl.dep_0055B2FC(matName, 'Ka', dep_008F58DC);
                        Diffuse.Color:=objMtl.dep_0055B2FC(matName, 'Kd', dep_008F58FC);
                        Diffuse.Alpha:=dep_0089A5D4(objMtl.dep_0055B1A8(matName, 'd'), 1);
                        if Diffuse.Alpha<1 then
                           libMat.Material.BlendingMode:=bmTransparency;
                        case StrToIntDef(objMtl.dep_0055B1A8(matName, 'illum'), 1) of
                           0 : begin // non-lit material
                              libMat.Material.MaterialOptions:=[moNoLighting];
                           end;
                           1 : ; // flat, non-shiny material
                           2 : begin // specular material
                              Specular.Color:=objMtl.dep_0055B2FC(matName, 'Ks', dep_008F58BC);
                           end;
                        else
                           // unknown, assume unlit
                           libMat.Material.MaterialOptions:=[moNoLighting];
                           Diffuse.Color:=dep_008F58FC;
                        end;
                        Shininess:=StrToIntDef(objMtl.dep_0055B1A8(matName, 'Ns'), 1);
                     end;
                     // setup texture
                     texName:=objMtl.dep_0055B1A8(matName, 'map_Kd');
                     if texName<>'' then begin
                        try
                           with libMat.Material.Texture do begin
                              Image.LoadFromFile(texName);
                              Disabled:=False;
                              TextureMode:=tmModulate;
                           end;
                        except
                           on E: TC004E91E4 do begin
                              if not dep_005091FC.IgnoreMissingTextures then
                                 raise;
                           end;
                        end;
                     end;
                  finally
                     objMtl.Free;
                     fs.Free;
                  end;
               end;
            end else Result:=matName;
         end else Result:='';
      end;
   end;

var
   command, objMtlFileName, curMtlName : String;
begin
   FEof:=False;
   FSourceStream:=aStream;
   FLineNo:=0;
   objMtlFileName:='';
   curMtlName:='';

   mesh:=TC004F5F88.dep_004F8E8C(dep_005091FC.MeshObjects);
   mesh.Mode:=momFaceGroups;

   faceGroupNames:=TStringList.Create;
   faceGroupNames.Duplicates:=dupAccept;
   faceGroupNames.Sorted:=True;
   try

      faceGroup:=nil;

      while not FEof do begin
         dep_00559384;
         if FLine='' then
            Continue; { Skip blank line }
         if FLine[1] in ['#', '$'] then
            Continue; { Skip comment and alternate comment }

         command:=AnsiUpperCase(dep_00558AE0(FLine, ' '));

         if command='V' then begin
            ReadHomogeneousVector;
            Mesh.Vertices.dep_004A9D04(hv[0], hv[1], hv[2]);
         end else if command='VT' then begin
            ReadAffineVector;
            Mesh.TexCoords.dep_004A9D04(av[0], av[1], 0);
         end else if command='VN' then begin
            ReadAffineVector;
            Mesh.Normals.dep_004A9D04(av[0], av[1], av[2]);
         end else if command='VP' then begin
            { Parameter Space Vertex: Ignore }
         end else if command='G' then begin
            { Only the first name on the line, multiple groups not supported. }
            SetCurrentFaceGroup(dep_00558AE0(FLine, ' '), curMtlName);
         end else if command='F' then begin
            ReadFace(curMtlName);
         end else if command='O' then begin
            { Object Name:  Ignore }
         end else if command='MTLLIB' then begin
            objMtlFileName:=dep_00558AE0(FLine, ' ');
         end else if command='USEMTL' then begin
            curMtlName:=GetOrAllocateMaterial(objMtlFileName, dep_00558AE0(FLine, ' '));
            if faceGroup=nil then SetCurrentFaceGroup('', curMtlName)
            else SetCurrentFaceGroup(faceGroup.Name, curMtlName);
         end else if command='S' then begin
            { Smooth Group: Ignore }
         end else if command='T' then begin
            ReadTriangleStrip;
         end else if command='Q' then begin
            ReadTriangleStripContinued;
         end else dep_005594B8('Unsupported Command '''+command+'''');
      end;

      mesh.FaceGroups.dep_00509174;

      dep_005596D4(mesh);

   finally
      faceGroupNames.Free;
   end;
end;

end.
