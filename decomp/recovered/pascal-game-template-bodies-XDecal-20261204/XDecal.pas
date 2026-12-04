unit XDecal;

{ Source revision of GB0080A66Cs.TX0080A66C.sub_0080A66C (game-template-bodies-260-20261123): the decal's mesh
  builder 0x80A66C (IDR XDecal.sub_0080A66C) in the real unit XDecal (IDR unit name, RTTI unit name of its four
  classes) as TXDecal.BuildList, the override of GLScene's BuildList at virtual slot 36 of the scene objects
  (TXDecal's VMT 0x809788 holds 0x80A66C at +0x90; TOSWBaseSceneObject's slot body 0x4C9A0C is empty).

  The unit's classes in their native VMT order: TXDecal (VMT 0x809788, parent OSWScene.TOSWCustomSceneObject (size
  0xA8), size 0x158) with its complete field layout, TXDecalItem (0x809BC0, parent TCollectionItem), TXDecalCollection
  (0x809CB0, parent TCollection) and TXDecalManager (0x809DF0, parent TObject) as type stubs (no members; owner
  decision Q-META6-1 A). Delphi 7 numbers a unit's anonymous types in declaration order; every class declaration
  takes one number, the implementation section one, then the routines' anonymous local types in source order:
  TXDecal `.1`, TXDecalItem `.2`, TXDecalCollection `.3`, TXDecalManager `.4`, the implementation `.5`, then
  BuildList's three two-level arrays (inner level first): the positions `.6`/`.7` (native 0x80A5B0/0x80A5D0,
  element size 12), the normals `.8`/`.9` (0x80A5F0/0x80A610) and the texture points `.10`/`.11` (0x80A630/
  0x80A650, element size 8; Delphi spells `.10` as `.01`). No other routine of the unit before BuildList has an
  anonymous local type (no TypeInfo record lies between the classes and 0x80A5B0).

  Layout of TXDecal (every offset is read or written by a routine of the unit, 0x809EF8..0x80CA40; published
  property names where the class TypeInfo 0x809878 has one, the others descriptive):
    A8 Name (published Name reads/writes the field; InitTable String), AC HeightField (XHeightField.TXHeightField),
    B0 Width, B4 Height (Singles; Create := 4.0), B8 the texture offset (glTranslated under TexOffsetEnable; Create
    clears B8/BC), C4 the size scale (multiplies Width/Height here; Create := 1.0, 1.0), D0 the texture scale
    (glScalef under TexScaleEnable; Create := 1.0, 1.0), DC the centre BuildList computes (TAffineVector; Assign
    0x80A0A8 copies B8..E4 as these four triples), E8 TexRollAngle's field (read by the getter 0x80A2D4, written by
    the setter 0x80A294), F0/100 the sine and cosine of the roll angle (the setter calls GLScene's SinCos of an
    Extended 0x4A6624 with @F0 in eax, @100 in edx: two Extended fields, 8-aligned), 10C Epsilon, 110..114 the
    Booleans TexRotateEnable, TexScaleEnable, TexOffsetEnable, TexOffsetByRotate, TexFlipVertical, 118
    SelectionOffset, 11C Selected, 120 a TVector (Create copies the typed constant 0x8F595C, (1, 0, 0, 1)), 130/134
    two OSWGraph TOSWSamplingScale objects (Create: class 0x5418B4, Destroy frees them; declared with the nearest
    declarable ancestor TOSWUpdateAbleObject, owner decision B2), 138 the manager (Destroy calls the manager's
    0x80C824 with the decal; Assign copies it), 13C..148 the four seasonal material names (InitTable Strings), 14C
    the triangle count (BuildList; Create := 0). The eight bytes at 150 are layout-only (owner decision V5): no
    instruction of the unit or of the Cossacks 3 editor's XDecal (C:/cos-vanilla/editor.exe, TXDecal VMT 0x9847F8,
    same layout) addresses them. Published properties and the other methods are outside this description.

  BuildList (the template body of round 260 with the real types): for every grid point of the decal's area it asks
  the height field for the height (OnGetHeight at +0xB8 of TXHeightField), builds the normal from four neighbour
  heights, computes the texture coordinates (flipped by TexFlipVertical), sets the texture matrix (rotation by the
  roll angle, offset, scale) and draws the area as one GL_TRIANGLE_STRIP with the front face inverted.

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): TexRollAngle's getter
  0x80A2D4 (accepted, round 7); OSWGeometry's Floor 0x4A6AA0, AffineVectorMake 0x4A2144 and NormalizeVector 0x4A328C
  and its typed constant YVector (imported-data cell 0x8FC6BC -> 0x8F4A74, typed-const-cell-v1, Q-ANONJ-1);
  OSWState's InvertGLFrontFace 0x88F970 and ResetGLFrontFace 0x88F99C; the opengl32 import thunks of the OpenGL
  unit (IDR _Unit97, no TypeInfo in its segment: the name is not established, so they are declared here, as the
  installed OSWAtmosphere revision declares an _Unit87 routine) 0x4AFC6C..0x4AFE9C. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, XHeightField;

type
  TXDecalManager = class;

  TXDecal = class(TOSWCustomSceneObject)
  private
    FName: String;                                { A8 }
    FHeightField: TXHeightField;                  { AC }
    FWidth: Single;                               { B0 }
    FHeight: Single;                              { B4 }
    FTexOffset: TAffineVector;                    { B8 }
    FScale: TAffineVector;                        { C4 }
    FTexScale: TAffineVector;                     { D0 }
    FCenter: TAffineVector;                       { DC }
    FTexRollAngle: Single;                        { E8 }
    FTexRollSin: Extended;                        { F0 }
    FTexRollCos: Extended;                        { 100 }
    FEpsilon: Single;                             { 10C }
    FTexRotateEnable: Boolean;                    { 110 }
    FTexScaleEnable: Boolean;                     { 111 }
    FTexOffsetEnable: Boolean;                    { 112 }
    FTexOffsetByRotate: Boolean;                  { 113 }
    FTexFlipVertical: Boolean;                    { 114 }
    FSelectionOffset: Single;                     { 118 }
    FSelected: Boolean;                           { 11C }
    FSelectionColor: TVector;                     { 120 }
    FSamplingScaleX: TOSWUpdateAbleObject;        { 130 }
    FSamplingScaleY: TOSWUpdateAbleObject;        { 134 }
    FManager: TXDecalManager;                     { 138 }
    FSummerLibMaterialName: String;               { 13C }
    FAutumnLibMaterialName: String;               { 140 }
    FWinterLibMaterialName: String;               { 144 }
    FSpringLibMaterialName: String;               { 148 }
    FTriangleCount: Integer;                      { 14C }
    FReserved150: Double;                         { 150 }
  public
    function dep_0080A2D4: Single;                { TexRollAngle's getter }
    procedure BuildList(var rci: TRenderContextInfo); override;
  end;

  TXDecalItem = class(TCollectionItem);

  TXDecalCollection = class(TCollection);

  TXDecalManager = class(TObject);

implementation

uses
  OSWGeometry, OSWState;

{ The opengl32 imports of the OpenGL unit (IDR _Unit97) as placeholders bound to the native thunks. }
procedure dep_004AFD74(mode: Cardinal); stdcall; begin end;                      { glMatrixMode }
procedure dep_004AFDCC; stdcall; begin end;                                       { glPushMatrix }
procedure dep_004AFDBC; stdcall; begin end;                                       { glPopMatrix }
procedure dep_004AFD4C; stdcall; begin end;                                       { glLoadIdentity }
procedure dep_004AFE6C(x, y, z: Double); stdcall; begin end;                      { glTranslated }
procedure dep_004AFDDC(angle, x, y, z: Double); stdcall; begin end;               { glRotated }
procedure dep_004AFDEC(x, y, z: Single); stdcall; begin end;                      { glScalef }
procedure dep_004AFE74(x, y, z: Single); stdcall; begin end;                      { glTranslatef }
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;                       { glBegin }
procedure dep_004AFCD4; stdcall; begin end;                                       { glEnd }
procedure dep_004AFD94(v: PSingle); stdcall; begin end;                           { glNormal3fv }
procedure dep_004AFE04(v: PSingle); stdcall; begin end;                           { glTexCoord2fv }
procedure dep_004AFE9C(v: PSingle); stdcall; begin end;                           { glVertex3fv }

function TXDecal.dep_0080A2D4: Single; begin Result := 0; end;

procedure TXDecal.BuildList(var rci: TRenderContextInfo);
var
  Angle: Single;
  Ht: Single;
  MinX, MinY: Integer;
  W, H: Single;
  TexP: TTexPoint;
  Pos: array of array of TAffineVector;
  Nrm: array of array of TAffineVector;
  Tex: array of array of TTexPoint;
  Color: TVector;
  MaxX, MaxY: Integer;
  I, J: Integer;
begin
  FTriangleCount := 0;
  if (FHeightField = nil) or rci.ignoreMaterials then
    Exit;
  if FScale[0] <> 0 then
    W := FWidth * FScale[0]
  else
    W := FWidth;
  if FScale[1] <> 0 then
    H := FHeight * FScale[1]
  else
    H := FHeight;
  MinX := dep_004A6AA0(Position.X - W * 0.5);
  MinY := dep_004A6AA0(Position.Z - H * 0.5);
  MaxX := dep_004A6AA0(W * 0.5 + Position.X + 1);
  MaxY := dep_004A6AA0(H * 0.5 + Position.Z + 1);
  SetLength(Pos, MaxY - MinY + 1, MaxX - MinX + 1);
  SetLength(Nrm, MaxY - MinY + 1, MaxX - MinX + 1);
  SetLength(Tex, MaxY - MinY + 1, MaxX - MinX + 1);
  for I := 0 to Length(Pos) - 1 do
    for J := 0 to Length(Pos[I]) - 1 do
    begin
      Pos[I][J] := dep_004A2144(MinX + J, 0, MinY + I);
      FHeightField.OnGetHeight(Pos[I][J][0], -Pos[I][J][2], Pos[I][J][1], Color, TexP);
      Pos[I][J][1] := Pos[I][J][1] + FEpsilon;
      Nrm[I][J] := YVector;
      FHeightField.OnGetHeight(Pos[I][J][0], -(Pos[I][J][2] + 1), Ht, Color, TexP);
      Nrm[I][J][2] := Pos[I][J][1] - Ht + Nrm[I][J][2];
      FHeightField.OnGetHeight(Pos[I][J][0], -(Pos[I][J][2] - 1), Ht, Color, TexP);
      Nrm[I][J][2] := Ht - Pos[I][J][1] + Nrm[I][J][2];
      FHeightField.OnGetHeight(Pos[I][J][0] + 1, -Pos[I][J][2], Ht, Color, TexP);
      Nrm[I][J][0] := Pos[I][J][1] - Ht + Nrm[I][J][0];
      FHeightField.OnGetHeight(Pos[I][J][0] - 1, -Pos[I][J][2], Ht, Color, TexP);
      Nrm[I][J][0] := Ht - Pos[I][J][1] + Nrm[I][J][0];
      dep_004A328C(Nrm[I][J]);
      if FTexFlipVertical then
      begin
        Tex[I][J].T := (dep_004A2144(MinX + J, 0, MinY + I)[0] - (Position.X - W * 0.5)) / W;
        Tex[I][J].S := (dep_004A2144(MinX + J, 0, MinY + I)[2] - (Position.Z - H * 0.5)) / H;
      end
      else
      begin
        Tex[I][J].S := (dep_004A2144(MinX + J, 0, MinY + I)[0] - (Position.X - W * 0.5)) / W;
        Tex[I][J].T := (dep_004A2144(MinX + J, 0, MinY + I)[2] - (Position.Z - H * 0.5)) / H;
      end;
    end;
  if FTexRotateEnable then
    Angle := dep_0080A2D4
  else
    Angle := 0;
  if FTexFlipVertical then
    Angle := Angle - 90;
  FCenter := dep_004A2144(Position.X, Pos[Length(Pos) div 2][Length(Pos[0]) div 2][1], Position.Z);
  dep_004AFD74($1702);  // GL_TEXTURE
  dep_004AFDCC;
  dep_004AFD4C;
  if FTexOffsetByRotate then
  begin
    if FTexRotateEnable or FTexFlipVertical then
    begin
      dep_004AFE6C(0.5, 0.5, 0);
      dep_004AFDDC(Angle, 0, 0, 1);
      dep_004AFE6C(-0.5, -0.5, 0);
    end;
    if FTexOffsetEnable then
      dep_004AFE6C(FTexOffset[0], FTexOffset[1], 0);
  end
  else
  begin
    if FTexOffsetEnable then
      dep_004AFE6C(FTexOffset[0], FTexOffset[1], 0);
    if FTexRotateEnable or FTexFlipVertical then
    begin
      dep_004AFE6C(0.5, 0.5, 0);
      dep_004AFDDC(Angle, 0, 0, 1);
      dep_004AFE6C(-0.5, -0.5, 0);
    end;
  end;
  if FTexScaleEnable then
    dep_004AFDEC(FTexScale[0], FTexScale[1], 0);
  dep_004AFD74($1700);  // GL_MODELVIEW
  dep_004AFDCC;
  dep_004AFE74(-Position.X, -Position.Y, -Position.Z);
  rci.GLStates.dep_0088F970;
  dep_004AFC6C(5);  // GL_TRIANGLE_STRIP
  for I := 0 to Length(Pos) - 2 do
  begin
    for J := 0 to Length(Pos[I]) - 1 do
    begin
      dep_004AFD94(@Nrm[I + 1][J]);
      dep_004AFE04(@Tex[I + 1][J]);
      dep_004AFE9C(@Pos[I + 1][J]);
      dep_004AFD94(@Nrm[I][J]);
      dep_004AFE04(@Tex[I][J]);
      dep_004AFE9C(@Pos[I][J]);
    end;
    if I < Length(Pos) - 2 then
    begin
      dep_004AFE9C(@Pos[I][Length(Pos[I]) - 1]);
      dep_004AFE9C(@Pos[I + 2][0]);
    end;
  end;
  dep_004AFCD4;
  rci.GLStates.dep_0088F99C;
  dep_004AFDBC;
  dep_004AFD74($1702);
  dep_004AFDBC;
  dep_004AFD74($1700);
  FTriangleCount := (Length(Pos) - 1) * (Length(Pos[0]) - 1) * 2;
end;

end.
