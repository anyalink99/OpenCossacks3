unit ZLib;
{$I oc3.inc}

{ Compat: the Delphi 7 ZLib unit (TCompressionStream / TDecompressionStream) as the original game links it
  (0x497778..0x497D26, zlib 1.0.4: D7ZDeflate, D7ZInflate): the same bytes are written, and reading ends the same
  way on cut off or damaged data:
  - input that ends too early is no error, Read returns the shorter count;
  - damaged input raises ECompressionError from Read (the original checks inflate with its CCheck) with the text
    'Error'. }

interface

uses SysUtils, Classes, D7ZDeflate, D7ZInflate;

type
  EZlibError = class(Exception);
  ECompressionError = class(EZlibError);
  EDecompressionError = class(EZlibError);

  TCompressionLevel = (clNone, clFastest, clDefault, clMax);

  TCustomZlibStream = class(TStream)
  private
    FStrm: TStream;                          { 04 }
    FStrmPos: Integer;                       { 08 }
    FBuffer: array[0..65535] of Byte;        { 50 }
  public
    constructor Create(Strm: TStream);
  end;

  TCompressionStream = class(TCustomZlibStream)
  private
    FZRec: TD7ZStream;                       { 18 }
  public
    constructor Create(CompressionLevel: TCompressionLevel; Dest: TStream);
    destructor Destroy; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
  end;

  TDecompressionStream = class(TCustomZlibStream)
  private
    FZRec: TD7ZInput;                        { 18 }
  public
    constructor Create(Source: TStream);
    destructor Destroy; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
  end;

implementation

const
  Levels: array[TCompressionLevel] of ShortInt = (0, 1, -1, 9);  { 0x8F3F8C }

resourcestring
  sError = 'Error';                                              { 0x497460 }
  sInvalidStreamOp = 'Invalid stream operation';                 { 0x497458 }

{ 0x497778 }
function CCheck(Code: Integer): Integer;
begin
  Result := Code;
  if Code < 0 then
    raise ECompressionError.Create(sError);
end;

{ 0x4977D8 }
function DCheck(Code: Integer): Integer;
begin
  Result := Code;
  if Code < 0 then
    raise EDecompressionError.Create(sError);
end;

{ 0x497838 }
constructor TCustomZlibStream.Create(Strm: TStream);
begin
  inherited Create;
  FStrm := Strm;
  FStrmPos := Strm.Position;
end;

{ 0x4978A0 }
constructor TCompressionStream.Create(CompressionLevel: TCompressionLevel; Dest: TStream);
begin
  inherited Create(Dest);
  FZRec.next_out := @FBuffer;
  FZRec.avail_out := SizeOf(FBuffer);
  CCheck(D7DeflateInit(FZRec, Levels[CompressionLevel]));
end;

{ 0x49791C }
destructor TCompressionStream.Destroy;
begin
  FZRec.next_in := nil;
  FZRec.avail_in := 0;
  try
    if FStrm.Position <> FStrmPos then
      FStrm.Position := FStrmPos;
    while (CCheck(D7Deflate(FZRec, D7Z_FINISH)) <> D7Z_STREAM_END) and (FZRec.avail_out = 0) do
    begin
      FStrm.WriteBuffer(FBuffer, SizeOf(FBuffer));
      FZRec.next_out := @FBuffer;
      FZRec.avail_out := SizeOf(FBuffer);
    end;
    if FZRec.avail_out < SizeOf(FBuffer) then
      FStrm.WriteBuffer(FBuffer, SizeOf(FBuffer) - FZRec.avail_out);
  finally
    D7DeflateEnd(FZRec);
  end;
  inherited Destroy;
end;

{ 0x497A34 }
function TCompressionStream.Read(var Buffer; Count: Longint): Longint;
begin
  raise ECompressionError.Create(sInvalidStreamOp);
  Result := 0;
end;

{ 0x497A4C }
function TCompressionStream.Write(const Buffer; Count: Longint): Longint;
begin
  FZRec.next_in := @Buffer;
  FZRec.avail_in := Count;
  if FStrm.Position <> FStrmPos then
    FStrm.Position := FStrmPos;
  while FZRec.avail_in > 0 do
  begin
    CCheck(D7Deflate(FZRec, D7Z_NO_FLUSH));
    if FZRec.avail_out = 0 then
    begin
      FStrm.WriteBuffer(FBuffer, SizeOf(FBuffer));
      FZRec.next_out := @FBuffer;
      FZRec.avail_out := SizeOf(FBuffer);
      FStrmPos := FStrm.Position;
    end;
  end;
  Result := Count;
end;

{ 0x497ADC }
function TCompressionStream.Seek(Offset: Longint; Origin: Word): Longint;
begin
  if (Offset = 0) and (Origin = soFromCurrent) then
    Result := FZRec.total_in
  else
    raise ECompressionError.Create(sInvalidStreamOp);
end;

{ 0x497B04 }
constructor TDecompressionStream.Create(Source: TStream);
begin
  inherited Create(Source);
  FZRec.next_in := @FBuffer;
  FZRec.avail_in := 0;
  DCheck(D7InflateInit(FZRec));
end;

{ 0x497B64 }
destructor TDecompressionStream.Destroy;
begin
  FStrm.Seek(-FZRec.avail_in, soFromCurrent);
  D7InflateEnd(FZRec);
  inherited Destroy;
end;

{ 0x497BA4 }
function TDecompressionStream.Read(var Buffer; Count: Longint): Longint;
begin
  FZRec.next_out := @Buffer;
  FZRec.avail_out := Count;
  if FStrm.Position <> FStrmPos then
    FStrm.Position := FStrmPos;
  while FZRec.avail_out > 0 do
  begin
    if FZRec.avail_in = 0 then
    begin
      FZRec.avail_in := FStrm.Read(FBuffer, SizeOf(FBuffer));
      if FZRec.avail_in = 0 then
        Break;
      FZRec.next_in := @FBuffer;
      FStrmPos := FStrm.Position;
    end;
    { PORT: the original goes on after the end of the zlib stream; with bytes left behind it that loop never ends.
      The port returns what it has, as the original does when nothing follows the stream. }
    if CCheck(D7Inflate(FZRec)) = D7Z_STREAM_END then
      Break;
  end;
  Result := Count - FZRec.avail_out;
end;

{ 0x497C44 }
function TDecompressionStream.Write(const Buffer; Count: Longint): Longint;
begin
  raise EDecompressionError.Create(sInvalidStreamOp);
  Result := 0;
end;

{ 0x497C5C }
function TDecompressionStream.Seek(Offset: Longint; Origin: Word): Longint;
var
  I: Integer;
  Buf: array[0..4095] of Byte;
begin
  if (Offset = 0) and (Origin = soFromBeginning) then
  begin
    DCheck(D7InflateReset(FZRec));
    FZRec.next_in := @FBuffer;
    FZRec.avail_in := 0;
    FStrm.Position := 0;
    FStrmPos := 0;
  end
  else if ((Offset >= 0) and (Origin = soFromCurrent)) or
    ((Offset - FZRec.total_out > 0) and (Origin = soFromBeginning)) then
  begin
    if Origin = soFromBeginning then
      Dec(Offset, FZRec.total_out);
    if Offset > 0 then
    begin
      for I := 1 to Offset div SizeOf(Buf) do
        ReadBuffer(Buf, SizeOf(Buf));
      ReadBuffer(Buf, Offset mod SizeOf(Buf));
    end;
  end
  else
    raise EDecompressionError.Create(sInvalidStreamOp);
  Result := FZRec.total_out;
end;

end.
