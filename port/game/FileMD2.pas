unit FileMD2;
{$I oc3.inc}

{ Reader of Quake 2 MD2 model files (native unit FileMD2, code 0x54FB6C..0x54FF98). Ported from the disassembly
  of decomp/game-g/cossacks.exe; the records read from the file keep the on-disk layout. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWVectorLists;

const
  MAX_MD2_SKINS = 32;
  MAX_MD2_SKINNAME = 64;
  MAX_MD2_VERTICES = 16384;     { texture coordinate buffer of the original ($10000 bytes) }
  MD2_FRAME_BUFFER = 262145;    { frame buffer of the original }

type
  { file header ($44 bytes) }
  TMD2Header = packed record
    Ident: LongInt;             { 00 }
    Version: LongInt;           { 04 }
    SkinWidth: LongInt;         { 08 }
    SkinHeight: LongInt;        { 0C }
    FrameSize: LongInt;         { 10 }
    Num_Skins: LongInt;         { 14 }
    Num_Vertices: LongInt;      { 18 }
    Num_TextureCoords: LongInt; { 1C }
    Num_VertexIndices: LongInt; { 20 }
    Num_GLCommands: LongInt;    { 24 }
    Num_Frames: LongInt;        { 28 }
    Offset_Skins: LongInt;      { 2C }
    Offset_TextureCoords: LongInt; { 30 }
    Offset_Triangles: LongInt;  { 34 }
    Offset_Frames: LongInt;     { 38 }
    Offset_GLCommands: LongInt; { 3C }
    Offset_End: LongInt;        { 40 }
  end;
  TVector2s = packed array[0..1] of SmallInt;
  { file triangle (12 bytes) }
  TMD2Triangle = packed record
    VertexIndex: packed array[0..2] of SmallInt;
    TextureCoordIndex: packed array[0..2] of SmallInt;
  end;
  TMD2AliasVertex = packed record
    V: packed array[0..2] of Byte;
    LightNormalIndex: Byte;
  end;
  { file frame: scale, translate, 16-char name, vertices }
  TMD2AliasFrame = packed record
    Scale: TAffineVector;       { 00 }
    Translate: TAffineVector;   { 0C }
    Name: array[0..15] of AnsiChar; { 18 }
    Vertices: array[0..0] of TMD2AliasVertex; { 28 }
  end;
  PMD2AliasFrame = ^TMD2AliasFrame;

  { triangle kept in memory (36 bytes) }
  TMD2VertexIndex = packed record
    A, B, C: LongInt;
    A_S, A_T, B_S, B_T, C_S, C_T: Single;
  end;
  PMD2VertexIndexArray = ^TMD2VertexIndexArray;
  TMD2VertexIndexArray = array[0..MaxInt div SizeOf(TMD2VertexIndex) - 1] of TMD2VertexIndex;
  PMD2FrameArray = ^TMD2FrameArray;
  TMD2FrameArray = array[0..MaxInt div SizeOf(Pointer) - 1] of PAffineVectorArray;

  { TFileMD2 (VMT 0x54FB14, instance size $1C) }
  TFileMD2 = class(TObject)
  public
    FiFrames: Integer;                          { 04 }
    FiVertices: Integer;                        { 08 }
    FiTriangles: Integer;                       { 0C }
    BufferOwner: PByte;                         { 10  one block: triangles, frame pointers, frame vertices }
    m_index_list: PMD2VertexIndexArray;         { 14 }
    m_frame_list: PMD2FrameArray;               { 18 }
    constructor Create;                         { 0x54FB6C }
    destructor Destroy; override;               { 0x54FBA8 }
    procedure Sub_0054FBD4;                     { FreeLists }
    procedure Sub_0054FBEC(AStream: TStream);   { LoadFromStream }
    procedure FreeLists; inline;
    procedure LoadFromStream(AStream: TStream); inline;
    property iFrames: Integer read FiFrames;
    property iVertices: Integer read FiVertices;
    property iTriangles: Integer read FiTriangles;
  end;

implementation

{ 0x54FB6C (no inherited call) }
constructor TFileMD2.Create;
begin
  m_index_list := nil;
  m_frame_list := nil;
  FiFrames := 0;
  FiVertices := 0;
  FiTriangles := 0;
end;

{ 0x54FBA8 }
destructor TFileMD2.Destroy;
begin
  Sub_0054FBD4;
  inherited Destroy;
end;

{ 0x54FBD4 }
procedure TFileMD2.Sub_0054FBD4;
begin
  if BufferOwner <> nil then
  begin
    FreeMem(BufferOwner);
    BufferOwner := nil;
  end;
end;

procedure TFileMD2.FreeLists;
begin
  Sub_0054FBD4;
end;

procedure TFileMD2.LoadFromStream(AStream: TStream);
begin
  Sub_0054FBEC(AStream);
end;

type
  PTexCoordBuf = ^TTexCoordBuf;
  TTexCoordBuf = array[0..MAX_MD2_VERTICES - 1] of TVector2s;

{ 0x54FBEC. PORT: the original keeps the skin, texture coordinate and frame buffers on the stack ($50878 bytes);
  here they are heap blocks of the same size (behaviour unchanged). The trimmed frame name is computed and dropped,
  as in the original. Integer/Integer and Byte*Single+Single are x87 extended expressions stored as Single. }
procedure TFileMD2.Sub_0054FBEC(AStream: TStream);
var
  Header: TMD2Header;
  Triangle: TMD2Triangle;
  Skins: PByte;
  TextureCoords: PTexCoordBuf;
  Frame: PMD2AliasFrame;
  I, J: Integer;
  IndexBytes, FrameBytes, VertexBytes: Integer;
  FrameName, S: AnsiString;
  V: PAffineVectorArray;
begin
  GetMem(Skins, MAX_MD2_SKINS * MAX_MD2_SKINNAME);
  GetMem(TextureCoords, SizeOf(TTexCoordBuf));
  GetMem(Frame, MD2_FRAME_BUFFER);
  try
    Sub_0054FBD4;
    AStream.Read(Header, $44);
    FiFrames := Header.Num_Frames;
    FiVertices := Header.Num_Vertices;
    FiTriangles := Header.Num_VertexIndices;
    IndexBytes := SizeOf(TMD2VertexIndex) * Header.Num_VertexIndices;
    FrameBytes := SizeOf(Pointer) * Header.Num_Frames;
    VertexBytes := SizeOf(TAffineVector) * Header.Num_Vertices;
    GetMem(BufferOwner, IndexBytes + FrameBytes + VertexBytes * Header.Num_Frames);
    m_index_list := PMD2VertexIndexArray(BufferOwner);
    m_frame_list := PMD2FrameArray(BufferOwner + IndexBytes);
    for I := 0 to Header.Num_Frames - 1 do
      m_frame_list^[I] := PAffineVectorArray(BufferOwner + IndexBytes + FrameBytes + I * VertexBytes);
    AStream.Read(Skins^, Header.Num_Skins * MAX_MD2_SKINNAME);
    AStream.Read(TextureCoords^, Header.Num_TextureCoords * SizeOf(TVector2s));
    for I := 0 to Header.Num_VertexIndices - 1 do
    begin
      AStream.Read(Triangle, SizeOf(TMD2Triangle));
      with m_index_list^[I] do
      begin
        A := Triangle.VertexIndex[2];
        B := Triangle.VertexIndex[1];
        C := Triangle.VertexIndex[0];
        A_S := TextureCoords^[Triangle.TextureCoordIndex[2]][0] / Header.SkinWidth;
        A_T := TextureCoords^[Triangle.TextureCoordIndex[2]][1] / Header.SkinHeight;
        B_S := TextureCoords^[Triangle.TextureCoordIndex[1]][0] / Header.SkinWidth;
        B_T := TextureCoords^[Triangle.TextureCoordIndex[1]][1] / Header.SkinHeight;
        C_S := TextureCoords^[Triangle.TextureCoordIndex[0]][0] / Header.SkinWidth;
        C_T := TextureCoords^[Triangle.TextureCoordIndex[0]][1] / Header.SkinHeight;
      end;
    end;
    for I := 0 to Header.Num_Frames - 1 do
    begin
      AStream.Read(Frame^, Header.FrameSize);
      { Delphi array-to-string conversion: up to the first #0, at most 16 chars }
      SetString(S, PAnsiChar(@Frame^.Name[0]), 16);
      SetLength(S, StrLen(PAnsiChar(S)));
      FrameName := Trim(S);
      S := Copy(FrameName, Length(FrameName) - 1, 1);
      if S[1] in ['0'..'9'] then
        FrameName := Copy(FrameName, 1, Length(FrameName) - 2)
      else
        FrameName := Copy(FrameName, 1, Length(FrameName) - 1);
      V := m_frame_list^[I];
      for J := 0 to Header.Num_Vertices - 1 do
      begin
        {$PUSH}{$R-}
        V^[J][0] := Frame^.Vertices[J].V[0] * Frame^.Scale[0] + Frame^.Translate[0];
        V^[J][1] := Frame^.Vertices[J].V[1] * Frame^.Scale[1] + Frame^.Translate[1];
        V^[J][2] := Frame^.Vertices[J].V[2] * Frame^.Scale[2] + Frame^.Translate[2];
        {$POP}
      end;
    end;
  finally
    FreeMem(Frame);
    FreeMem(TextureCoords);
    FreeMem(Skins);
  end;
end;

end.
