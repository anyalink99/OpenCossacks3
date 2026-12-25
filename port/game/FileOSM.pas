unit FileOSM;
{$I oc3.inc}

{ Reader of the OSM model files (native unit FileOSM, code 0x55037C..0x5507C0). An OSM file is an MD2-like
  file: a $44-byte MD2 header, skins, texture coordinates, $18-byte triangles, frames (16-byte name, then 16-byte
  vertices: position + 4 unused bytes) and, if data follows, one colour vector per vertex. Ported from the
  disassembly of decomp/game-g/cossacks.exe; the records read from the file keep the on-disk layout. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWVectorLists;

type
  { file header ($44 bytes, read in one piece) }
  TOSMHeader = packed record
    Ident: LongInt;             { 00 }
    Version: LongInt;           { 04 }
    SkinWidth: LongInt;         { 08 }
    SkinHeight: LongInt;        { 0C }
    FrameSize: LongInt;         { 10 }
    SkinTotal: LongInt;         { 14 }
    NumVertices: LongInt;       { 18 }
    TexCoordTotal: LongInt;     { 1C }
    TriangleTotal: LongInt;     { 20 }
    NumGLCmds: LongInt;         { 24 }
    FrameTotal: LongInt;        { 28 }
    OfsSkins: LongInt;          { 2C }
    OfsTexCoords: LongInt;      { 30 }
    OfsTriangles: LongInt;      { 34 }
    OfsFrames: LongInt;         { 38 }
    OfsGLCmds: LongInt;         { 3C }
    OfsEnd: LongInt;            { 40 }
  end;
  { file triangle ($18 bytes) }
  TOSMFileTriangle = packed record
    Vertex: array[0..2] of LongInt;
    TexCoord: array[0..2] of LongInt;
  end;
  TOSMTexCoord = packed record
    S, T: Single;
  end;
  { triangle kept in memory (36 bytes): vertex indices reversed, U/V pairs }
  TOSMTriangleData = packed record
    A, B, C: LongInt;
    UV: array[0..5] of Single;
  end;
  POSMTriangleDataArray = ^TOSMTriangleDataArray;
  TOSMTriangleDataArray = array[0..MaxInt div SizeOf(TOSMTriangleData) - 1] of TOSMTriangleData;
  POSMFramePtrArray = ^TOSMFramePtrArray;
  TOSMFramePtrArray = array[0..MaxInt div SizeOf(Pointer) - 1] of PAffineVectorArray;

  { TFileOSM (instance size $24) }
  TFileOSM = class(TObject)
  public
    FFrameCount: Integer;                       { 04 }
    FVertexCount: Integer;                      { 08 }
    FTriangleCount: Integer;                    { 0C }
    FBuffer: PByte;                             { 10  one block: triangles, frame pointers, frame vertices }
    FBufferSize: Integer;                       { 14 }
    FColors: TVectorList;                       { 18 }
    FFrames: POSMFramePtrArray;                 { 1C }
    FTriangles: POSMTriangleDataArray;          { 20 }
    constructor Create;                         { 0x55037C }
    destructor Destroy; override;               { 0x5503E4 }
    procedure Sub_00550418;                     { free the buffer, clear the colours }
    procedure Sub_00550448(Stream: TStream);    { load }
  end;

implementation

{ 0x55037C }
constructor TFileOSM.Create;
begin
  FFrameCount := 0;
  FVertexCount := 0;
  FTriangleCount := 0;
  FBuffer := nil;
  FBufferSize := 0;
  FTriangles := nil;
  FFrames := nil;
  FColors := TVectorList.Create;
  FColors.FClearReleasesMemory := False;
end;

{ 0x5503E4 }
destructor TFileOSM.Destroy;
begin
  Sub_00550418;
  FColors.Free;
  inherited Destroy;
end;

{ 0x550418 }
procedure TFileOSM.Sub_00550418;
begin
  if FBuffer = nil then Exit;
  FreeMem(FBuffer);
  FBuffer := nil;
  FBufferSize := 0;
  FTriangles := nil;
  FFrames := nil;
  FColors.Sub_004A96C4;
end;

const
  { stack buffers of the original (0x550448): 32 skins of 64 bytes, 81920 texture coordinates, $140001-byte frame }
  SKIN_BYTES = 32 * 64;
  MAX_TEXCOORDS = 81920;
  FRAME_BYTES = $140001;

type
  PTexCoordBuf = ^TTexCoordBuf;
  TTexCoordBuf = array[0..MAX_TEXCOORDS - 1] of TOSMTexCoord;

{ 0x550448. PORT: the original keeps the texture coordinate and frame buffers on the stack ($1E0880 bytes); here they
  are heap blocks of the same size (behaviour unchanged). The trimmed frame name is computed and dropped, as in the
  original. }
procedure TFileOSM.Sub_00550448(Stream: TStream);
var
  H: TOSMHeader;
  Tri: TOSMFileTriangle;
  Skins: PByte;
  ST: PTexCoordBuf;
  Frame: PByte;
  TriBytes, PtrBytes, FrameVBytes, Size, I, J: Integer;
  Name, S: AnsiString;
  NameBuf: array[0..15] of AnsiChar;
  Src: PAffineVector;
begin
  GetMem(Skins, SKIN_BYTES);
  GetMem(ST, SizeOf(TTexCoordBuf));
  GetMem(Frame, FRAME_BYTES);
  try
    Stream.Read(H, $44);
    FFrameCount := H.FrameTotal;
    FVertexCount := H.NumVertices;
    FTriangleCount := H.TriangleTotal;
    TriBytes := H.TriangleTotal * 36;
    PtrBytes := H.FrameTotal * 4;     // PORT: 32-bit pointer table as in the original (block size from the file)
    FrameVBytes := H.NumVertices * 12;
    Size := PtrBytes + TriBytes + FrameVBytes * H.FrameTotal;
    {$IFDEF CPU64}
    Size := Size + H.FrameTotal * (SizeOf(Pointer) - 4);
    PtrBytes := H.FrameTotal * SizeOf(Pointer);
    {$ENDIF}
    if FBuffer = nil then
    begin
      FBufferSize := Size;
      GetMem(FBuffer, FBufferSize);
    end
    else if Size > FBufferSize then
    begin
      FBufferSize := Size;
      ReallocMem(FBuffer, FBufferSize);
    end;
    FTriangles := POSMTriangleDataArray(FBuffer);
    FFrames := POSMFramePtrArray(FBuffer + TriBytes);
    for I := 0 to H.FrameTotal - 1 do
      FFrames^[I] := PAffineVectorArray(FBuffer + TriBytes + PtrBytes + I * FrameVBytes);
    Stream.Read(Skins^, H.SkinTotal shl 6);
    Stream.Read(ST^, H.TexCoordTotal shl 3);
    for I := 0 to H.TriangleTotal - 1 do
    begin
      Stream.Read(Tri, $18);
      with FTriangles^[I] do
      begin
        A := Tri.Vertex[2];
        B := Tri.Vertex[1];
        C := Tri.Vertex[0];
        UV[0] := ST^[Tri.TexCoord[2]].S;
        UV[1] := ST^[Tri.TexCoord[2]].T;
        UV[2] := ST^[Tri.TexCoord[1]].S;
        UV[3] := ST^[Tri.TexCoord[1]].T;
        UV[4] := ST^[Tri.TexCoord[0]].S;
        UV[5] := ST^[Tri.TexCoord[0]].T;
      end;
    end;
    for I := 0 to H.FrameTotal - 1 do
    begin
      Stream.Read(Frame^, H.FrameSize);
      Move(Frame^, NameBuf, 16);
      SetString(S, PAnsiChar(@NameBuf[0]), 16);
      { the original converts the 16-char array like Delphi's LStrFromArray: up to the first #0 }
      SetLength(S, StrLen(PAnsiChar(S)));
      if Length(S) > 16 then SetLength(S, 16);
      Name := Trim(S);
      S := Copy(Name, Length(Name) - 1, 1);
      if S[1] in ['0'..'9'] then
        Name := Copy(Name, 1, Length(Name) - 2)
      else
        Name := Copy(Name, 1, Length(Name) - 1);
      for J := 0 to H.NumVertices - 1 do
      begin
        Src := PAffineVector(Frame + $10 + J * 16);
        FFrames^[I]^[J] := Src^;
      end;
    end;
    if Stream.Position < Stream.Size then
    begin
      FColors.Sub_004A95B4(H.NumVertices);
      Stream.Read(FColors.List^, FColors.Sub_004A967C);
    end;
  finally
    FreeMem(Frame);
    FreeMem(ST);
    FreeMem(Skins);
  end;
end;

end.
