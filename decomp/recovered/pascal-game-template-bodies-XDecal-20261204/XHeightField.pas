unit XHeightField;
{ Source revision of GB00812A54 (game-template-bodies-185-20261123) and GB0081A978 (game-template-bodies-96-20261123):
  the real unit XHeightField (IDR unit name, RTTI unit name of every type below) with its first four classes in their
  native VMT order: TXHeightFieldCacheInfo (VMT 0x81243C, parent TObject, size 0x1CC), TXHeightFieldFaceGroup
  (0x8124C4, TObject, 0x10), TXHeightFieldSector (0x812528, TObject, 0x30) and TXHeightField (0x8126AC, parent
  OSWScene.TOSWBaseSceneObject (size 0xA0), size 0x1A4). Delphi 7 numbers a unit's anonymous types in declaration
  order and every class declaration takes one number before its fields: TXHeightFieldCacheInfo is `.1`, its cell
  rows `array of TCacheCellsLine` `.2` (0x8123CC), TXHeightFieldFaceGroup `.3`, TXHeightFieldSector `.4`,
  TXHeightField `.5` and its three two-level arrays (inner level first) `.6`/`.7` (sectors, 0x812574/0x81259C),
  `.8`/`.9` (SmallInt corner heights, 0x8125C4/0x8125EC) and `.10`/`.11` (ShortInt corner marks, 0x812614/0x81263C;
  Delphi spells `.10` as `.01`). The named dynamic arrays TMultMaterialVertexDataArray (0x8122AC),
  TMultMaterialQuadDataArray (0x8122EC), TMultMaterialGroupDataArray (0x812358, element record
  TMultMaterialGroupData 0x81232C, 16 bytes, Quads managed at 8) and TCacheCellsLine (0x812398, 48-byte elements)
  take no number. The three native InitTables list exactly the managed fields declared here.

  Layouts (every offset is read or written by a routine of this unit; views are the accepted C3 views that already
  model the same objects):
  * TXHeightFieldCacheInfo: Create 0x81A918 (lists 0x34/0x38 through the TPersistentObjectList class pointer,
    owner 0x1C8), Destroy 0x81A978 (this revision), 0x81AE94/0x81AEAC (Mode/Options 0x0C/0x10 and the bounds
    0x14..0x20: view TBuildPreparation96.SetBounds/Prepare), 0x81AC98/0x81ADF8 (row length 0x08 and the Single
    steps 0x24/0x28 with their reciprocals 0x2C/0x30: `fld 1.0; fdiv` of the same stack Singles), 0x81AC54 (calls
    the face query 0x40 with the face descriptions at 0x50: view TBuildContext94.Query), 0x81AB9C/0x81AA3C (vertex
    and group buckets 0x1B8..0x1C4: views TBuildContext94.AppendVertex/AppendQuad), the event 0x48 called with the
    signature of GLScene's TGetHeightEvent (0x814692: var z in edx, var color in ecx, x, y and var texPoint on the
    stack). The five 72-byte face descriptions fill 0x50..0x1B7 exactly. The dword at 0x3C is layout-only: no
    instruction of the unit (0x811F00..0x81B000) addresses it (owner decision V5).
  * TXHeightFieldFaceGroup / TXHeightFieldSector: views TFaceGroup94 / TSector94 (SectorGeometry94, the native
    constructors and accessors of this unit) and TSectorView93 (Dirty at 0x24).
  * TXHeightField: Create 0x8127E0 (every default: 0xA0..0xA8 nil, the sets 0x148/0x149/0xCA from code constants,
    0xC9 := 0, Single 1.0 at 0x154/0x158, the three arrays cleared, Step 0x13C := 16, the cache info 0x12C, the
    Booleans 0x15C/0x168/0x169/0x174, the FBO handle 0x170 (TOSWFBOHandle), the material 0x16C (OSWTexture
    TOSWMaterial), 0x178/0x17C nil, the Booleans 0x180/0x181/0x183/0x184 and the Single 0x188 = -0.7), Destroy
    0x812A54 (this revision), Assign 0x8133D0 (0xAC..0xBC, 0xC8, 0x149, 0x150, 0x15C, 0x160, 0x169), the setters
    0x817DBC (0xA4), 0x817DF4 (0xA0), 0x8133C8 (0xAC), 0x8186E4 (OnGetHeight 0xB8), 0x818690 (0x150), the cache
    routines 0x8185F0/0x81805C/0x817E2C/0x817F70 (0x130..0x148, 0x169: views THeightFieldCache93 and
    THeightCoordinates92 name Columns/Rows/Step, CornerHeights/CornerMarks, Flags/DrawFlags and CacheDirty), the
    builders 0x813AC8/0x813FF0 (events 0xB0..0xC4, 0xC9 compared with 2, 0xCC/0xFC as the quads of XViewFrustum
    0x828E3C, 0x148/0x149 bit tests, 0x14C triangle count, 0x154/0x158, 0x168, 0x16C) and 0x8184D8 (the event
    0x160 called with two Singles), 0x8185C0 (OnGetHeight2 0xC0 with the signature of GLScene's TGetHeight2Event),
    0x818708/0x81872C (0xA8, 0x180), 0x8139A0 (0x178, 0x184, 0x188), 0x815A78/0x817A50 (0x17C), 0x81366C/0x8136E0
    (0x174, 0x170), 0x8179C4 (0x14C, 0x183) and 0x814EF8 (the bounds 0x18C/0x198 filled by 0x828E3C). The Boolean
    at 0x182 is layout-only (V5). Objects of other units are declared with their nearest declarable ancestor (owner
    decision B2): the terrain data 0xA0 and set library 0xA4 (XTerrainData), the material library 0xAC, the links
    0xA8/0x178/0x17C, the FBO handle 0x170 (TObject) and the material 0x16C (OSWMisc.TOSWUpdateAbleObject, as
    TOSWCustomSceneObject.FMaterial). The colour mode (0xC9) and the options (0x149: default
    [hfoTextureCoordinates] from the code constant 0x812A38, bits 0/1 tested by 0x8183F6/0x813DCD) take the types of
    GLScene's TGLHeightField, of which the class is a fork; the cache flags 0x148 (default [], bit 0 tested by
    0x818062) view 93's. The set 0xCA (default [hgNone] from the same constant) selects the debug grids that the render routine 0x814EF8
    draws: bit 0 or the empty set skips them, bits 1..4 draw cell grids of size Step (0x13C), 4, 2 and 1 through the
    nested routine 0x8145E4, bit 5 the overlay 0x814770; its element names are descriptive (no TypeInfo).
  XDecal revision: GLScene's OnGetHeight is the public read of FOnGetHeight (the class publishes nothing; the decal
  calls the event at +0xB8/+0xBC of its height field; the setter 0x8186E4 is outside this description).
  Native boundaries: TXHeightField.dep_008127D8 (clears 0xC8) and dep_008185F0 (the cache release), the parent
  destructor TOSWBaseSceneObject.Destroy (0x4C980C) and TPersistentObjectList.dep_0089E1B4 (0x89E1B4). The record
  types without TypeInfo (cache cell, vertex, quad, face description, texture point quad) have invented names that do
  not reach the image (owner decision 2026-12-01). }

interface

uses
  OSWVectorTypes, OSWPersistentClasses, OSWMisc, OSWScene;

type
  TTexPoint = record
    S, T: Single;
  end;

  TTexPointQuad = array[0..3] of TTexPoint;

  TMultMaterialVertexData = record
    Position: TVector;
    Color: TVector;
    Normal: TAffineVector;
  end;

  TMultMaterialVertexDataArray = array of TMultMaterialVertexData;

  TMultMaterialQuadData = record
    Indices: array[0..3] of Integer;
    TexPoints: TTexPointQuad;
    TexPoints2: TTexPointQuad;
  end;

  TMultMaterialQuadDataArray = array of TMultMaterialQuadData;

  TMultMaterialGroupData = record
    Material: Integer;
    Flag: Boolean;
    Quads: TMultMaterialQuadDataArray;
    Count: Integer;
  end;

  TMultMaterialGroupDataArray = array of TMultMaterialGroupData;

  TCacheCell = record
    Position: TAffineVector;
    Color: TVector;
    TexPoint: TTexPoint;
    Normal: TAffineVector;
  end;

  TCacheCellsLine = array of TCacheCell;

  TFaceDescription = record
    Material: Integer;
    Flag: Boolean;
    TexPoints: TTexPointQuad;
    TexPoints2: TTexPointQuad;
  end;

  TFaceDescriptions = array[0..4] of TFaceDescription;

  TFaceQueryEvent = procedure(var Faces: TFaceDescriptions; var Count: Byte; X, Y: Single) of object;
  TGetHeightEvent = procedure(const X, Y: Single; var Z: Single; var Color: TVector;
    var TexPoint: TTexPoint) of object;
  TGetHeight2Event = procedure(Sender: TObject; const X, Y: Single; var Z: Single; var Color: TVector;
    var TexPoint: TTexPoint) of object;
  TCellChangedEvent = procedure(X, Y: Single) of object;

  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse);
  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided);
  THeightFieldOptions = set of THeightFieldOption;
  THeightFieldGrid = (hgNone, hgStep, hgCells4, hgCells2, hgCells1, hgOverlay);
  THeightFieldGrids = set of THeightFieldGrid;
  TCacheFlag = (cfSectors, cfCoordinates);
  TCacheFlags = set of TCacheFlag;

  TFrustumQuad = array[0..3] of TAffineVector;

  TXHeightField = class;
  TXHeightFieldSector = class;

  TXHeightFieldCacheInfo = class(TObject)
    FCells: array of TCacheCellsLine;             { 04 }
    FLineLength: Integer;                         { 08 }
    FMode: Integer;                               { 0C }
    FOptions: Integer;                            { 10 }
    FEndX: Single;                                { 14 }
    FStartX: Single;                              { 18 }
    FEndY: Single;                                { 1C }
    FStartY: Single;                              { 20 }
    FStepX: Single;                               { 24 }
    FStepY: Single;                               { 28 }
    FInvStepX: Single;                            { 2C }
    FInvStepY: Single;                            { 30 }
    FList34: TPersistentObjectList;               { 34 }
    FList38: TPersistentObjectList;               { 38 }
    FReserved3C: Integer;                         { 3C }
    FOnFaceQuery: TFaceQueryEvent;                { 40 }
    FOnGetHeight: TGetHeightEvent;                { 48 }
    FFaces: TFaceDescriptions;                    { 50 }
    FVertices: TMultMaterialVertexDataArray;      { 1B8 }
    FVertexCount: Integer;                        { 1BC }
    FGroups: TMultMaterialGroupDataArray;         { 1C0 }
    FGroupCount: Integer;                         { 1C4 }
    FOwner: TXHeightField;                        { 1C8 }
    destructor Destroy; override;
  end;

  TXHeightFieldFaceGroup = class(TObject)
    FMaterial: Integer;                           { 04 }
    FListHandle: TObject;                         { 08 }
    FSector: TXHeightFieldSector;                 { 0C }
  end;

  TXHeightFieldSector = class(TObject)
    FMinX: Single;                                { 04 }
    FMinY: Single;                                { 08 }
    FMaxX: Single;                                { 0C }
    FMaxY: Single;                                { 10 }
    FColumns: Integer;                            { 14 }
    FRows: Integer;                               { 18 }
    FGroups: TPersistentObjectList;               { 1C }
    FListHandle: TObject;                         { 20 }
    FDirty: Boolean;                              { 24 }
    FTriangles: Integer;                          { 28 }
    FVertexCount: Integer;                        { 2C }
  end;

  TXHeightField = class(TOSWBaseSceneObject)
  private
    FData: TObject;                               { A0 }
    FTerrainSetLibrary: TObject;                  { A4 }
    FLinkA8: TObject;                             { A8 }
    FMaterialLibrary: TObject;                    { AC }
    FOnFaceQuery: TFaceQueryEvent;                { B0 }
    FOnGetHeight: TGetHeightEvent;                { B8 }
    FOnGetHeight2: TGetHeight2Event;              { C0 }
    FBuilt: Boolean;                              { C8 }
    FColorMode: THeightFieldColorMode;            { C9 }
    FGrids: THeightFieldGrids;                    { CA }
    FViewQuad: TFrustumQuad;                      { CC }
    FViewQuad2: TFrustumQuad;                     { FC }
    FCacheInfo: TXHeightFieldCacheInfo;           { 12C }
    FSectors: array of array of TXHeightFieldSector; { 130 }
    FColumns: Integer;                            { 134 }
    FRows: Integer;                               { 138 }
    FStep: Integer;                               { 13C }
    FCornerHeights: array of array of SmallInt;   { 140 }
    FCornerMarks: array of array of ShortInt;     { 144 }
    FCacheFlags: TCacheFlags;                     { 148 }
    FOptions: THeightFieldOptions;                { 149 }
    FTriangleCount: Integer;                      { 14C }
    FFlag150: Boolean;                            { 150 }
    FScaleX: Single;                              { 154 }
    FScaleY: Single;                              { 158 }
    FFlag15C: Boolean;                            { 15C }
    FOnCellChanged: TCellChangedEvent;            { 160 }
    FFlag168: Boolean;                            { 168 }
    FCacheDirty: Boolean;                         { 169 }
    FMaterial: TOSWUpdateAbleObject;              { 16C }
    FFBOHandle: TObject;                          { 170 }
    FFBODirty: Boolean;                           { 174 }
    FLink178: TObject;                            { 178 }
    FLink17C: TObject;                            { 17C }
    FFlag180: Boolean;                            { 180 }
    FFlag181: Boolean;                            { 181 }
    FFlag182: Boolean;                            { 182 }
    FFlag183: Boolean;                            { 183 }
    FFlag184: Boolean;                            { 184 }
    FSingle188: Single;                           { 188 }
    FBoundsMin: TAffineVector;                    { 18C }
    FBoundsMax: TAffineVector;                    { 198 }
  public
    procedure dep_008127D8;
    procedure dep_008185F0;
    destructor Destroy; override;
    property OnGetHeight: TGetHeightEvent read FOnGetHeight;
  end;

implementation

destructor TXHeightFieldCacheInfo.Destroy;
var
  I: Integer;
begin
  FList34.dep_0089E1B4;
  FList38.Free;
  for I := 0 to Length(FCells) - 1 do
    FCells[I] := nil;
  FCells := nil;
  FVertices := nil;
  for I := 0 to Length(FGroups) - 1 do
    FGroups[I].Quads := nil;
  FGroups := nil;
  inherited;
end;

procedure TXHeightField.dep_008127D8; begin end;
procedure TXHeightField.dep_008185F0; begin end;

destructor TXHeightField.Destroy;
begin
  dep_008127D8;
  dep_008185F0;
  FSectors := nil;
  FCornerHeights := nil;
  FCornerMarks := nil;
  FCacheInfo.Free;
  FMaterial.Destroy;
  FFBOHandle.Destroy;
  inherited Destroy;
end;

end.
