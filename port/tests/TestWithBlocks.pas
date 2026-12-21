unit TestWithBlocks;
{ `with` blocks over records, array elements and casts: the names inside resolve to the fields of the with-object
  (not to locals, parameters or Self fields of the same name), at the offsets the native routines use. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestWithBlocks = class(TTestCase)
  published
    procedure TestChunkColorF;
    procedure TestChunkMatAcubic;
    procedure TestInitMeshObj;
    procedure TestRegExprSubExpressions;
    procedure TestSkeletonBoneCreatedByReader;
  end;

implementation

uses
  Types3DS, Const3DS, File3DS, Utils3DS, OSWRegExpr, OSWVectorFileObjects;

{ a reader whose stream holds one chunk: 6 header bytes and the payload }
function ReadChunk(Tag: Word; const Payload; PayloadSize: Integer; var Chunk: TChunk3DS): TFile3DS;
var
  S: TMemoryStream;
  Hdr: array[0..5] of Byte;
begin
  S := TMemoryStream.Create;
  FillChar(Hdr, SizeOf(Hdr), 0);
  S.WriteBuffer(Hdr, SizeOf(Hdr));
  S.WriteBuffer(Payload, PayloadSize);
  Result := TFile3DS.Create;
  Result.FStream := S;
  Result.FOwnStream := True;
  FillChar(Chunk, SizeOf(Chunk), 0);
  Chunk.Tag := Tag;
  Chunk.Size := 6 + PayloadSize;
  Chunk.Position := 0;
  Result.ReadChunkData(@Chunk);
end;

procedure TTestWithBlocks.TestChunkColorF;
var
  F: TFile3DS;
  C: TChunk3DS;
  P: array[0..2] of Single;
begin
  { 0x54C79C COLOR_F: with Chunk.Data.ColorF^ do Red/Green/Blue := ReadSingle }
  P[0] := 0.25; P[1] := 0.5; P[2] := 0.75;
  F := ReadChunk(COLOR_F, P, SizeOf(P), C);
  try
    AssertTrue('allocated', C.Data.ColorF <> nil);
    AssertEquals('red', 0.25, C.Data.ColorF^.Red, 0);
    AssertEquals('green', 0.5, C.Data.ColorF^.Green, 0);
    AssertEquals('blue', 0.75, C.Data.ColorF^.Blue, 0);
    FreeMem(C.Data.ColorF);
  finally
    F.Free;
  end;
end;

procedure TTestWithBlocks.TestChunkMatAcubic;
var
  F: TFile3DS;
  C: TChunk3DS;
  P: packed record
    Shade, Anti: Byte;
    Flags: SmallInt;
    MapSize, Interval: Cardinal;
  end;
begin
  { 0x54C79C MAT_ACUBIC: ShadeLevel, Antialias (bytes), Flags (short), MapSize, FrameInterval (cardinals) }
  P.Shade := 3; P.Anti := 4; P.Flags := -2; P.MapSize := 256; P.Interval := 7;
  F := ReadChunk(MAT_ACUBIC, P, SizeOf(P), C);
  try
    AssertEquals('shade level', 3, C.Data.MatAcubic^.ShadeLevel);
    AssertEquals('antialias', 4, C.Data.MatAcubic^.Antialias);
    AssertEquals('flags', -2, C.Data.MatAcubic^.Flags);
    AssertEquals('map size', 256, C.Data.MatAcubic^.MapSize);
    AssertEquals('frame interval', 7, C.Data.MatAcubic^.FrameInterval);
    FreeMem(C.Data.MatAcubic);
  finally
    F.Free;
  end;
end;

procedure TTestWithBlocks.TestInitMeshObj;
var
  M: TMesh3DS;
begin
  { 0x549EC0: with Result do NVertices/NFaces/Map..., then the arrays of those counts }
  M := InitMeshObj(4, 2, InitTextArray3DS);
  try
    AssertEquals('vertices', 4, M.NVertices);
    AssertEquals('faces', 2, M.NFaces);
    AssertEquals('texture vertices', 4, M.NTextVerts);
    AssertEquals('no vertex flags', 0, M.NVFlags);
    AssertEquals('tile x', 1, M.Map.TileX, 0);
    AssertEquals('tile y', 1, M.Map.TileY, 0);
    AssertEquals('scale', 1, M.Map.Scale, 0);
    AssertEquals('matrix 0', 1, M.Map.Matrix[0], 0);
    AssertEquals('matrix 4', 1, M.Map.Matrix[4], 0);
    AssertEquals('cylinder height', 1, M.Map.CH, 0);
    AssertTrue('vertex array', M.VertexArray <> nil);
    AssertTrue('face array', M.FaceArray <> nil);
    AssertTrue('texture array', M.TextArray <> nil);
    AssertTrue('no vertex flag array', M.VFlagArray = nil);
  finally
    RelMeshObjField(M, RelAll3DS);   { ReleaseMeshObj also disposes the record }
  end;
end;

procedure TTestWithBlocks.TestRegExprSubExpressions;
var
  L: TStringList;
begin
  { with Stack[StackIdx] do SubExprIdx/StartPos are the stack record's fields; SubExprLen is the local }
  L := TStringList.Create;
  try
    AssertEquals('balanced', 0, RegExprSubExpressions('a(b)(c(d))', L, False));
    AssertEquals('count', 4, L.Count);
    AssertEquals('whole expression', 'a(b)(c(d))', L[0]);
    AssertEquals('whole pos/len', 1 or (10 shl 16), PtrInt(L.Objects[0]));
    AssertEquals('first', 'b', L[1]);
    AssertEquals('second', 'c(d)', L[2]);
    AssertEquals('third', 'd', L[3]);
    AssertEquals('first pos/len', 2 or (3 shl 16), PtrInt(L.Objects[1]));
    AssertEquals('second pos/len', 5 or (6 shl 16), PtrInt(L.Objects[2]));
    AssertEquals('third pos/len', 7 or (3 shl 16), PtrInt(L.Objects[3]));
  finally
    L.Free;
  end;
end;

procedure TTestWithBlocks.TestSkeletonBoneCreatedByReader;
var
  List: TSkeletonBoneList;
  Bone: TSkeletonBone;
begin
  { 0x4F8518: with (Sender as TSkeletonBone) do FOwner := Self; FSkeleton := Self.FSkeleton
    (bone +60 := list, bone +1C := list +1C) }
  List := TSkeletonBoneList(TSkeletonRootBoneList.NewInstance);
  Bone := TSkeletonBone(TSkeletonBone.NewInstance);
  try
    List.FSkeleton := TSkeleton(Pointer(List));   { any distinct non-nil value }
    List.AfterObjectCreatedByReader(Bone);
    AssertTrue('owner', Bone.FOwner = List);
    AssertTrue('skeleton', Pointer(Bone.FSkeleton) = Pointer(List));
    AssertTrue('list keeps its skeleton', Pointer(List.FSkeleton) = Pointer(List));
  finally
    Bone.FreeInstance;
    List.FreeInstance;
  end;
end;

initialization
  RegisterTest(TTestWithBlocks);
end.
