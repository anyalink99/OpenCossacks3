unit fileosm;

interface

uses Classes, OSWGeometry, OSWVectorLists, TypesOSM;

type
  TFileOSM = class(TObject) // @size $24
  public
    FrameCount: Integer; // @offset $04
    VertexCount: Integer; // @offset $08
    TriangleCount: Integer; // @offset $0C
    FModelData: Pointer; // @offset $10
    FAllocated: Integer; // @offset $14
    Colors: TVectorList; // @offset $18
    Frames: POSMFrames; // @offset $1C
    Triangles: POSMVertexIndex; // @offset $20
    constructor Create; // @addr $55037C
    destructor Destroy; override; // @addr $5503E4
    procedure FreeLists; // @addr $550418
    procedure LoadFromStream(Stream: TStream); // @addr $550448
  end;

implementation
// @unit-initialization $5507B8
// @unit-finalization $550788

uses SysUtils, OSWVectorTypes;

{ @routine $55037C TFileOSM_Create }
constructor TFileOSM.Create;
begin
  FrameCount := 0;
  VertexCount := 0;
  TriangleCount := 0;
  FModelData := nil;
  FAllocated := 0;
  Triangles := nil;
  Frames := nil;
  Colors := TVectorList.Create;
  Colors.ReleaseOnClear := False;
end;
{ @end $55037C }

{ @routine $5503E4 TFileOSM_Destroy }
destructor TFileOSM.Destroy;
begin
  FreeLists;
  Colors.Free;
  inherited Destroy;
end;
{ @end $5503E4 }

{ @routine $550418 TFileOSM_FreeLists }
procedure TFileOSM.FreeLists;
begin
  if FModelData <> nil then
  begin
    FreeMem(FModelData);
    FModelData := nil;
    FAllocated := 0;
    Triangles := nil;
    Frames := nil;
    Colors.Clear;
  end;
end;
{ @end $550418 }

{ @routine $550448 TFileOSM_LoadFromStream }
procedure TFileOSM.LoadFromStream(Stream: TStream);
var
  Index: Integer;
  FrameName: AnsiString;
  Frame: POSMAliasFrame;
  Vertex, TriangleBytes, FrameBytes, VertexBytes, TotalBytes: Integer;
  Header: TOSMHeader;
  Triangle: TOSMTriangle;
  TexCoords: array[0..81919] of TVector2f;
  Skins: array[0..31, 0..63] of Char;
  Buffer: array[0..1310720] of Byte;
begin
  Stream.Read(Header, SizeOf(Header));
  FrameCount := Header.NumFrames;
  VertexCount := Header.NumVertices;
  TriangleCount := Header.NumTriangles;
  TriangleBytes := SizeOf(TOSMVertexIndex) * Header.NumTriangles;
  FrameBytes := SizeOf(Pointer) * Header.NumFrames;
  VertexBytes := SizeOf(TAffineVector) * Header.NumVertices;
  TotalBytes := TriangleBytes + FrameBytes + VertexBytes * Header.NumFrames;
  if FModelData = nil then
  begin
    FAllocated := TotalBytes;
    GetMem(FModelData, FAllocated);
  end
  else if TotalBytes > FAllocated then
  begin
    FAllocated := TotalBytes;
    ReallocMem(FModelData, FAllocated);
  end;
  Triangles := FModelData;
  Frames := Pointer(PAnsiChar(FModelData) + TriangleBytes);
  for Index := 0 to Header.NumFrames - 1 do
    OSMFrameList(Frames)[Index] := Pointer(PAnsiChar(FModelData) + TriangleBytes + FrameBytes + Index * VertexBytes);
  Stream.Read(Skins, Header.NumSkins * 64);
  Stream.Read(TexCoords, Header.NumTexCoords * SizeOf(TVector2f));
  for Index := 0 to Header.NumTriangles - 1 do
  begin
    Stream.Read(Triangle, SizeOf(Triangle));
    with OSMIndexList(Triangles)[Index] do
    begin
      A := Triangle.VertexIndex[2];
      B := Triangle.VertexIndex[1];
      C := Triangle.VertexIndex[0];
      A_S := TexCoords[Triangle.TexCoordIndex[2]][0];
      A_T := TexCoords[Triangle.TexCoordIndex[2]][1];
      B_S := TexCoords[Triangle.TexCoordIndex[1]][0];
      B_T := TexCoords[Triangle.TexCoordIndex[1]][1];
      C_S := TexCoords[Triangle.TexCoordIndex[0]][0];
      C_T := TexCoords[Triangle.TexCoordIndex[0]][1];
    end;
  end;
  for Index := 0 to Header.NumFrames - 1 do
  begin
    Frame := POSMAliasFrame(@Buffer);
    Stream.Read(Frame^, Header.FrameSize);
    FrameName := Trim(Frame^.Name);
    if Copy(FrameName, Length(FrameName) - 1, 1)[1] in ['0'..'9'] then
      FrameName := Copy(FrameName, 1, Length(FrameName) - 2)
    else
      FrameName := Copy(FrameName, 1, Length(FrameName) - 1);
    for Vertex := 0 to Header.NumVertices - 1 do
      OSMVertexList(OSMFrameList(Frames)[Index])[Vertex] := Frame^.Vertices[Vertex].Position;
  end;
  if Stream.Position < Stream.Size then
  begin
    Colors.SetCount(Header.NumVertices);
    Stream.Read(Colors.Data^, Colors.DataSize);
  end;
end;
{ @end $550448 }

initialization
finalization
end.
