unit OSWFileOSM;
{$I oc3.inc}

{ The OSM vector file format (unit OSWFileOSM): loads the morph-animated meshes of TFileOSM and saves meshes as
  MD2 data. Written from the game binary (0x553A68..0x5543DA); the decomp/ recovery bodies were used for the
  callee names only. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWVectorLists, OSWApplicationFileIO, OSWVectorFileObjects;

type
  TOSWOSMVectorFile = class(TVectorFile)
  public
    class function Capabilities: TDataFileCapabilities; override;     { 0x553A8C }
    procedure LoadFromStream(Stream: TStream); override;               { 0x553A98 }
    procedure Slot24(Stream: TStream); override;                       { 0x553D2C: add the frames as morph targets }
    procedure SaveToStream(Stream: TStream); override;                 { 0x553F4C: MD2 }
  end;

var
  { 0x8F6210: keep one TFileOSM loader alive between loads (read by XBaseActor) }
  G008F6210: Boolean;
  { 0x8F620C: the shared loader }
  G008F620C: TObject;

procedure Sub_00553A68(Value: Boolean);      { set G008F6210 }
procedure Sub_00553A70;                      { free the shared loader }

implementation

uses OSWGeometry, FileOSM;

type
  { MD2 records written by SaveToStream (sizes as in the binary: 0x44, 8, 0x18, 0x10) }
  TMD2Header = packed record
    ident, version, skinwidth, skinheight, framesize: LongInt;
    num_skins, num_xyz, num_st, num_tris, num_glcmds, num_frames: LongInt;
    ofs_skins, ofs_st, ofs_tris, ofs_frames, ofs_glcmds, ofs_end: LongInt;
  end;
  TMD2TexCoord = packed record
    s, t: Single;
  end;
  TMD2Triangle = packed record
    index_xyz: array[0..2] of LongInt;
    index_st: array[0..2] of LongInt;
  end;
  TMD2FrameVertex = packed record
    v: TAffineVector;
    index: LongInt;
  end;
  { the triangle record of TFileOSM (36 bytes: three vertex indices, three U/V pairs) }
  TOSMTriangle = packed record
    A, B, C: LongInt;
    U0, V0, U1, V1, U2, V2: Single;
  end;
  POSMTriangleArray = ^TOSMTriangleArray;
  TOSMTriangleArray = array[0..MaxInt div SizeOf(TOSMTriangle) - 1] of TOSMTriangle;
  POSMFrameArray = ^TOSMFrameArray;
  TOSMFrameArray = array[0..MaxInt div SizeOf(Pointer) - 1] of PAffineVectorArray;

const
  { 0x8F6214 }
  FrameName: array[0..15] of AnsiChar = 'FRAME 000.......';

{ 0x553A68 }
procedure Sub_00553A68(Value: Boolean);
begin
  G008F6210 := Value;
end;

{ 0x553A70 }
procedure Sub_00553A70;
begin
  if G008F620C <> nil then
  begin
    G008F620C.Free;
    G008F620C := nil;
  end;
end;

function GetLoader: TFileOSM;
begin
  if G008F6210 then
  begin
    if G008F620C = nil then
      G008F620C := TFileOSM.Create;
    Result := TFileOSM(G008F620C);
  end
  else
    Result := TFileOSM.Create;
end;

{ TOSWOSMVectorFile }

{ 0x553A8C: the constant byte 3 }
class function TOSWOSMVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;

{ 0x553A98 }
procedure TOSWOSMVectorFile.LoadFromStream(Stream: TStream);
var
  L: TFileOSM;
  M: TMorphableMeshObject;
  G: TFGIndexTexCoordList;
  F: TMeshMorphTarget;
  I, J: Integer;
  T: POSMTriangleArray;
begin
  L := GetLoader;
  L.Sub_00550448(Stream);
  try
    M := TMorphableMeshObject.CreateOwned(Sub_005091FC.Sub_00509C98);
    M.SetColors(L.FColors);
    { PORT: the original tests Owner is TXBaseActor and then calls Owner again, dropping the result }
    Sub_005091FC;
    M.FMode := momFaceGroups;
    G := TFGIndexTexCoordList.CreateOwned(M.FFaceGroups);
    G.FMaterialName := '';
    { PORT: the lists are filled by adding (Add); only their room is set here. Setting their count (as the port
      did) left as many zero entries in front of the data: every building and ship drew all its triangles from
      vertex 0 and was invisible (test port/tests/TestVectorFormats.pas). }
    G.FVertexIndices.Capacity := L.FTriangleCount * 3;
    G.FTexCoords.Capacity := L.FTriangleCount * 3;
    T := POSMTriangleArray(L.FTriangles);
    for I := 0 to L.FTriangleCount - 1 do
      with T^[I] do
      begin
        G.Sub_00508954(A, U0, -V0);
        G.Sub_00508954(B, U1, -V1);
        G.Sub_00508954(C, U2, -V2);
      end;
    for I := 0 to L.FFrameCount - 1 do
      if I mod FDefaultModeValue = 0 then   { PORT: field +10 of the vector file (frames per morph target) }
      begin
        F := TMeshMorphTarget.CreateOwned(M.FMorphTargets);
        F.FName := IntToStr(I);
        F.FVertices.Capacity := L.FVertexCount;
        for J := 0 to L.FVertexCount - 1 do
          F.FVertices.Sub_004A9C10(POSMFrameArray(L.FFrames)^[I]^[J]);
        F.Sub_004F75BC(G.FVertexIndices, momTriangles, nil);
      end;
    if M.FMorphTargets.Count > 0 then
      M.Sub_004FB848(0);
  finally
    if not G008F6210 then
      L.Free;
  end;
end;

{ 0x553D2C }
procedure TOSWOSMVectorFile.Slot24(Stream: TStream);
var
  Ld: TFileOSM;
  I, J, K, N: Integer;
  Obj: TMeshMorphTarget;
begin
  Ld := GetLoader;
  Ld.Sub_00550448(Stream);
  for I := 0 to Sub_005091FC.Sub_00509C98.Count - 1 do
    if Sub_005091FC.Sub_00509C98.Sub_004FB2F0(I) is TMorphableMeshObject then
      for J := 0 to Ld.FFrameCount - 1 do
        if J mod FDefaultModeValue = 0 then
        begin
          Obj := TMeshMorphTarget.CreateOwned(
            TMorphableMeshObject(Sub_005091FC.Sub_00509C98.Sub_004FB2F0(I)).FMorphTargets);
          Obj.FName := IntToStr(Sub_005091FC.Sub_00509C98.Sub_004FB0C0);
          Obj.FVertices.Capacity := Ld.FVertexCount;
          for K := 0 to Ld.FVertexCount - 1 do
            Obj.FVertices.Sub_004A9C10(POSMFrameArray(Ld.FFrames)^[J]^[K]);
          for N := 0 to Sub_005091FC.Sub_00509C98.Sub_004FB2F0(I).FFaceGroups.Count - 1 do
            Obj.Sub_004F75BC(TFGVertexIndexList(
              Sub_005091FC.Sub_00509C98.Sub_004FB2F0(I).FFaceGroups.Sub_00509074(N)).FVertexIndices,
              momTriangles, nil);
        end;
  if not G008F6210 then
    Ld.Free;
end;

{ 0x553F4C }
procedure TOSWOSMVectorFile.SaveToStream(Stream: TStream);
type
  TSkins = array[0..31, 0..63] of AnsiChar;
  TSTArray = array[0..81919] of TMD2TexCoord;
var
  mo: TMorphableMeshObject;
  fg: TFGIndexTexCoordList;
  mt: TMeshMorphTarget;
  header: TMD2Header;
  tri: TMD2Triangle;
  vert: TMD2FrameVertex;
  color: TAffineVector;
  skins: TSkins;
  st: ^TSTArray;
  V: TAffineVector;
  i, j: Integer;
begin
  mo := nil;
  fg := nil;
  mt := nil;
  for j := 0 to Sub_005091FC.Sub_00509C98.Count - 1 do
    if (Sub_005091FC.Sub_00509C98.Sub_004FB2F0(j) is TMorphableMeshObject)
      and (TMorphableMeshObject(Sub_005091FC.Sub_00509C98.Sub_004FB2F0(j)).FMorphTargets.Count > 0) then
    begin
      mo := TMorphableMeshObject(Sub_005091FC.Sub_00509C98.Sub_004FB2F0(j));
      mt := mo.FMorphTargets.Sub_004FB73C(0);
      Break;
    end;
  if mo <> nil then
    for j := 0 to mo.FFaceGroups.Count - 1 do
      if mo.FFaceGroups.Sub_00509074(j) is TFGIndexTexCoordList then
      begin
        fg := TFGIndexTexCoordList(mo.FFaceGroups.Sub_00509074(j));
        Break;
      end;
  if fg = nil then Exit;

  header.ident := $32504449;   { 'IDP2' }
  header.version := 8;
  header.skinwidth := 256;
  header.skinheight := 256;
  header.framesize := mt.FVertices.Count * 16 + 16;
  header.num_skins := 1;
  header.num_xyz := mt.FVertices.Count;
  header.num_st := fg.FTexCoords.Count;
  header.num_tris := fg.Sub_00506734;   { virtual TriangleCount (slot $4C) }
  header.num_glcmds := 0;
  header.num_frames := mo.FMorphTargets.Count * FDefaultModeValue;
  header.ofs_skins := SizeOf(TMD2Header);
  header.ofs_st := header.ofs_skins + header.num_skins * 64;
  header.ofs_tris := header.ofs_st + header.num_st * 8;
  header.ofs_frames := header.ofs_tris + header.num_tris * 24;
  header.ofs_glcmds := header.ofs_frames + header.num_frames * header.framesize;
  header.ofs_end := header.ofs_glcmds + header.num_glcmds * 4;
  Stream.Write(header, SizeOf(TMD2Header));

  for i := 0 to header.num_skins - 1 do
    for j := 0 to 63 do
      skins[i][j] := ':';
  Stream.Write(skins, header.num_skins * 64);

  { PORT: the original keeps this 640 KB array on the stack }
  New(st);
  try
    for i := 0 to fg.FTexCoords.Count - 1 do
    begin
      V := fg.FTexCoords.Sub_004A9D98(i);
      st^[i].s := V[0];
      V := fg.FTexCoords.Sub_004A9D98(i);
      st^[i].t := -V[1];
    end;
    Stream.Write(st^, header.num_st * SizeOf(TMD2TexCoord));
  finally
    Dispose(st);
  end;

  for i := 0 to header.num_tris - 1 do
  begin
    tri.index_xyz[2] := fg.FVertexIndices.Sub_004AA618(i * 3);
    tri.index_xyz[1] := fg.FVertexIndices.Sub_004AA618(i * 3 + 1);
    tri.index_xyz[0] := fg.FVertexIndices.Sub_004AA618(i * 3 + 2);
    tri.index_st[2] := i * 3;
    tri.index_st[1] := i * 3 + 1;
    tri.index_st[0] := i * 3 + 2;
    Stream.Write(tri, SizeOf(TMD2Triangle));
  end;

  for i := 0 to header.num_frames - 1 do
  begin
    Stream.Write(FrameName, 16);
    for j := 0 to mo.FMorphTargets.Sub_004FB73C(i div FDefaultModeValue).FVertices.Count - 1 do
    begin
      V := mo.FMorphTargets.Sub_004FB73C(i div FDefaultModeValue).FVertices.Sub_004A9D98(j);
      Sub_004A21B4(vert.v, V);
      vert.index := j;
      Stream.Write(vert, SizeOf(TMD2FrameVertex));
    end;
  end;

  if mo.FColors.Count = mo.FVertices.Count then
    for i := 0 to mo.FColors.Count - 1 do
    begin
      Sub_004A21A0(color, mo.FColors.Sub_004AA220(i));
      Stream.Write(color, SizeOf(TAffineVector));
    end;
end;

initialization
  { 0x5543BC }
  Sub_004F70B4('osm', 'OSM files', TOSWOSMVectorFile);

finalization
  { 0x554384 }
  Sub_00553A70;
end.
