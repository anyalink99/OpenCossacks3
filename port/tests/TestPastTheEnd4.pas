unit TestPastTheEnd4;
{ Accesses past the end and through unallocated blocks in the scene units (fourth batch). Build with --checks
  (range checks) to prove that the accesses stay inside the arrays. GL calls without a current context do
  nothing. }

{$I oc3.inc}
{$R+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestPastTheEnd4 = class(TTestCase)
  published
    procedure TestBorderColourModesCoverEveryColourMode;
    procedure TestFanWithAShorterIndexList;
    procedure TestFanWithItsOwnIndices;
    procedure TestMaterialOptionsOfMoreThanOneByte;
    procedure TestMaterialOptionsOfOneByte;
  end;

implementation

uses
  OSWVectorTypes, OSWVectorLists, OSWPersistentClasses, OSWTexture, OSWVectorFileObjects, OSWOpenGL, XHeightField, XTerrainBorders;

procedure TTestPastTheEnd4.TestBorderColourModesCoverEveryColourMode;
var
  M: THeightFieldColorMode;
begin
  { 0x77C808 reads the mode of every colour mode but none from the table at 0x8FA574; the port had three of them
    and read past the table for hfcmAmbientAndDiffuse }
  AssertEquals('first', Ord(hfcmEmission), Low(BorderColorMaterialModes));
  AssertEquals('last', Ord(High(THeightFieldColorMode)), High(BorderColorMaterialModes));
  for M := hfcmEmission to High(THeightFieldColorMode) do
    AssertTrue('mode set', BorderColorMaterialModes[Ord(M)] <> 0);
  AssertEquals('emission', GL_EMISSION, BorderColorMaterialModes[Ord(hfcmEmission)]);
  AssertEquals('ambient', GL_AMBIENT, BorderColorMaterialModes[Ord(hfcmAmbient)]);
  AssertEquals('diffuse', GL_DIFFUSE, BorderColorMaterialModes[Ord(hfcmDiffuse)]);
  AssertEquals('ambient and diffuse', GL_AMBIENT_AND_DIFFUSE, BorderColorMaterialModes[Ord(hfcmAmbientAndDiffuse)]);
end;

function V3(X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
end;

{ a fan of five vertex indices; Source holds the vertices 0..4 at (I, 10 I, 100 I) }
procedure RunFan(IndexCount: Integer; out DestCount: Integer; out Last: TAffineVector);
var
  FG: TFGVertexIndexList;
  Source, Dest: TAffineVectorList;
  Indices: TIntegerList;
  I: Integer;
begin
  FG := TFGVertexIndexList.Create;
  Source := TAffineVectorList.Create;
  Dest := TAffineVectorList.Create;
  Indices := TIntegerList.Create;
  try
    FG.FMode := fgmmTriangleFan;
    for I := 0 to 4 do
    begin
      FG.FVertexIndices.Add(I);
      Source.Add(V3(I, 10 * I, 100 * I));
    end;
    { the entries past Count stay in the buffer: far outside Source }
    for I := 0 to 4 do
      Indices.Add(I);
    for I := 0 to 15 do
      Indices.Add(1000000);
    Indices.Count := IndexCount;
    FG.Sub_00506454(Source, Dest, Indices);
    DestCount := Dest.Count;
    if DestCount > 0 then
      Last := Dest.Sub_004A9D98(DestCount - 1)
    else
      Last := V3(-1, -1, -1);
  finally
    Indices.Free;
    Dest.Free;
    Source.Free;
    FG.Free;
  end;
end;

procedure TTestPastTheEnd4.TestFanWithAShorterIndexList;
var
  N: Integer;
  L: TAffineVector;
begin
  { 0x506454: the fan runs to the count of the vertex indices; three normal indices give one triangle, the
    original reads the fourth and fifth index past the end of the list }
  RunFan(3, N, L);
  AssertEquals('one triangle', 3, N);
  AssertEquals('its last vertex', 2, L[0], 0);
  RunFan(4, N, L);
  AssertEquals('two triangles', 6, N);
  AssertEquals('their last vertex', 30, L[1], 0);
end;

procedure TTestPastTheEnd4.TestFanWithItsOwnIndices;
var
  N: Integer;
  L: TAffineVector;
begin
  { as many indices as vertex indices: the three triangles of the fan, as before }
  RunFan(5, N, L);
  AssertEquals('three triangles', 9, N);
  AssertEquals('last vertex', 400, L[2], 0);
end;

{ a material library archive of version 1 with one material whose option set is OptSize bytes long (the bytes
  1 (moIgnoreFog), $02, $AA, ...); the texture offset after them is (7, 8, 9) }
procedure ReadMaterial(OptSize: Integer; out Opts: TMaterialOptions; out Culling: TFaceCulling;
  out Offset: Single);
var
  St: TMemoryStream;
  W: TBinaryWriter;
  R: TBinaryReader;
  ML: TOSWMaterialLibrary;
  Lib: TOSWLibMaterial;
  F: Single;
  B: Byte;
  I, Side: Integer;
begin
  St := TMemoryStream.Create;
  ML := TOSWMaterialLibrary.Create(nil);
  try
    W := TBinaryWriter.Create(St);
    try
      W.WriteInteger(1);          { archive version }
      W.WriteInteger(1);          { one material }
      W.WriteString('m');
      W.WriteBoolean(False);      { no picture }
      for Side := 0 to 1 do
      begin
        F := 0.5;
        for I := 1 to 13 do
          W.Write(F, SizeOf(F));  { ambient 3, diffuse 4, emission 3, specular 3 }
        B := 0;
        W.Write(B, 1);            { shininess, then the polygon mode }
        W.WriteInteger(0);
      end;
      W.WriteInteger(0);          { blending mode }
      W.WriteInteger(OptSize);
      for I := 1 to OptSize do
      begin
        case I of
          1: B := 1;
          2: B := 2;
        else
          B := $AA;
        end;
        W.Write(B, 1);
      end;
      for I := 7 to 9 do
      begin
        F := I;
        W.Write(F, SizeOf(F));    { texture offset }
      end;
      for I := 1 to 3 do
      begin
        F := 1;
        W.Write(F, SizeOf(F));    { texture scale }
      end;
      W.WriteString('');          { second texture name }
    finally
      W.Free;
    end;
    St.Position := 0;
    R := TBinaryReader.Create(St);
    try
      ML.Sub_004F14E8(R);
    finally
      R.Free;
    end;
    Lib := ML.Materials.Sub_004F0BE4(0);
    Opts := Lib.Material.FMaterialOptions;
    Culling := Lib.Material.FFaceCulling;
    Offset := Lib.TextureOffset.X;
  finally
    ML.Free;
    St.Free;
  end;
end;

procedure TTestPastTheEnd4.TestMaterialOptionsOfMoreThanOneByte;
var
  Opts: TMaterialOptions;
  Culling: TFaceCulling;
  Offset: Single;
begin
  { 0x4F17BE reads the option set with the size of the archive: six bytes write past the set over the face
    culling and the library material; the port reads the first byte and skips the others }
  ReadMaterial(6, Opts, Culling, Offset);
  AssertTrue('options from the first byte', Opts = [moIgnoreFog]);
  AssertEquals('face culling untouched', Ord(fcBufferDefault), Ord(Culling));
  AssertEquals('the stream goes on after the options', 7, Offset, 0);
end;

procedure TTestPastTheEnd4.TestMaterialOptionsOfOneByte;
var
  Opts: TMaterialOptions;
  Culling: TFaceCulling;
  Offset: Single;
begin
  ReadMaterial(1, Opts, Culling, Offset);
  AssertTrue('options', Opts = [moIgnoreFog]);
  AssertEquals('face culling', Ord(fcBufferDefault), Ord(Culling));
  AssertEquals('offset', 7, Offset, 0);
end;

initialization
  RegisterTest(TTestPastTheEnd4);
end.
