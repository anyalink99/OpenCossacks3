unit filemd2;

// Adapted from the GLScene MD2 loader. OSW keeps the mesh and frame data in one allocation.

interface

uses Classes, OSWGeometry, TypesMD2;

type
  TFileMD2 = class(TObject) // @size $1C
  public
    FiFrames: Integer; // @offset $04
    FiVertices: Integer; // @offset $08
    FiTriangles: Integer; // @offset $0C
    FModelData: Pointer; // @offset $10
    FIndices: PMD2VertexIndex; // @offset $14
    FFrames: PMD2Frames; // @offset $18
    constructor Create; // @addr $54FB6C
    destructor Destroy; override; // @addr $54FBA8
    procedure FreeLists; // @addr $54FBD4
    procedure LoadFromStream(aStream: TStream); // @addr $54FBEC
  end;

implementation

uses SysUtils, OSWVectorTypes;

{ @routine $54FB6C TFileMD2_Create }
constructor TFileMD2.Create;
begin
  FIndices := nil;
  FFrames := nil;
  FiFrames := 0;
  FiVertices := 0;
  FiTriangles := 0;
end;
{ @end $54FB6C }

{ @routine $54FBA8 TFileMD2_Destroy }
destructor TFileMD2.Destroy;
begin
  FreeLists;
  inherited;
end;
{ @end $54FBA8 }

{ @routine $54FBD4 TFileMD2_FreeLists }
procedure TFileMD2.FreeLists;
begin
  if Assigned(FModelData) then
  begin
    FreeMem(FModelData);
    FModelData := nil;
  end;
end;
{ @end $54FBD4 }

{ @routine $54FBEC TFileMD2_LoadFromStream }
procedure TFileMD2.LoadFromStream(aStream : TStream);
var
  I: integer;
  J: integer;
  Frame: PMD2AliasFrame;
  FrameName : String;
  Header: TMD2Header;
  Triangle: TMD2Triangle;
  Skins: array[0..31, 0..63] of char;
  Buffer: array[0..262144] of byte;
  TextureCoords: array[0..16383] of TVector2s;
  IndexBytes, FrameBytes, VertexBytes: Integer;
begin
  FreeLists;
  // read the modelinfo
  aStream.Read(Header, SizeOf(Header));
  FiFrames := Header.Num_Frames;
  FiVertices := Header.Num_Vertices;
  FiTriangles := Header.Num_VertexIndices;
  IndexBytes := SizeOf(TMD2VertexIndex) * Header.Num_VertexIndices;
  FrameBytes := SizeOf(Pointer) * Header.Num_Frames;
  VertexBytes := SizeOf(TAffineVector) * Header.Num_Vertices;
  GetMem(FModelData, IndexBytes + FrameBytes + VertexBytes * Header.Num_Frames);
  FIndices := FModelData;
  FFrames := Pointer(PAnsiChar(FModelData) + IndexBytes);
  for I := 0 to Header.Num_Frames - 1 do
    MD2FrameList(FFrames)[I] := Pointer(PAnsiChar(FModelData) + IndexBytes + FrameBytes + I * VertexBytes);
  // get the skins...
  aStream.Read(Skins, Header.Num_Skins * 64);
  // ...and the texcoords
  aStream.Read(TextureCoords, Header.Num_TextureCoords * SizeOf(TVector2s));
  for I := 0 to Header.Num_VertexIndices - 1 do begin
    aStream.Read(Triangle, SizeOf(TMD2Triangle));
    with MD2IndexList(FIndices)[I] do begin
      A := Triangle.VertexIndex[2];
      B := Triangle.VertexIndex[1];
      C := Triangle.VertexIndex[0];
      A_S := TextureCoords[Triangle.TextureCoordIndex[2]][0] / Header.SkinWidth;
      A_T := TextureCoords[Triangle.TextureCoordIndex[2]][1] / Header.SkinHeight;
      B_S := TextureCoords[Triangle.TextureCoordIndex[1]][0] / Header.SkinWidth;
      B_T := TextureCoords[Triangle.TextureCoordIndex[1]][1] / Header.SkinHeight;
      C_S := TextureCoords[Triangle.TextureCoordIndex[0]][0] / Header.SkinWidth;
      C_T := TextureCoords[Triangle.TextureCoordIndex[0]][1] / Header.SkinHeight;
    end;
  end;
  for I := 0 to Header.Num_Frames - 1 do begin
    Frame := PMD2AliasFrame(@Buffer);
    // read animation / frame info
    aStream.Read(Frame^, Header.FrameSize);
    FrameName := Trim(Frame^.Name);
    if Copy(FrameName, Length(FrameName) - 1, 1)[1] in ['0'..'9'] then
      FrameName := Copy(FrameName, 1, Length(FrameName) - 2)
    else
      FrameName := Copy(FrameName, 1, Length(FrameName) - 1);
    // fill the vertices list
    for J := 0 to Header.Num_Vertices - 1 do begin
      MD2VertexList(MD2FrameList(FFrames)[I])[J][0] := Frame^.Vertices[J].V[0] * Frame^.Scale[0] + Frame^.Translate[0];
      MD2VertexList(MD2FrameList(FFrames)[I])[J][1] := Frame^.Vertices[J].V[1] * Frame^.Scale[1] + Frame^.Translate[1];
      MD2VertexList(MD2FrameList(FFrames)[I])[J][2] := Frame^.Vertices[J].V[2] * Frame^.Scale[2] + Frame^.Translate[2];
    end;
  end;
end;
{ @end $54FBEC }

// @unit-initialization $54FF90
// @unit-finalization $54FF60
initialization
finalization
end.
