unit XRecordPackage;
{$I oc3.inc}

{ Record/network packages (native unit XRecordPackage, VA $5B3D08..$5B49CB).
  Wire format (byte for byte as the original): a 14-byte packed header followed by the payload.
    +0  PayloadSize: LongInt   (bytes after the header)
    +4  Kind: Word
    +6  RouteA: Cardinal
    +10 RouteB: Cardinal
  All multi-byte values are little-endian copies of the in-memory value (as the original, which copies bytes).
  FPosition is the write/fill position in FBuffer (header included), FReadPosition the read offset inside the
  payload (-1 = invalid). Bit fields pack LSB first into one byte. }

interface

uses
  SysUtils, Classes, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, ScktComp, IdUDPClient;

type
  EXPackageRead = class(Exception);

  TXPackageHeader = packed record
    PayloadSize: LongInt;                     { 0 }
    Kind: Word;                               { 4 }
    RouteA: Cardinal;                         { 6 }
    RouteB: Cardinal;                         { A }
  end;                                        { SizeOf = 14 }
  PXPackageHeader = ^TXPackageHeader;

  TXPackage = class(TObject)
  public
    FTag: Cardinal;                           { 04 }
    FBuffer: array of Byte;                   { 08 }
    FPosition: Integer;                       { 0C }
    FReadPosition: Integer;                   { 10 }
    FBitAccumulator: Byte;                    { 14 }
    FBitMask: Byte;                           { 15 }
  public
    destructor Destroy; override;                                                    { 0x5B3DA0 }
    function Sub_005B3DD4: Integer;                                                  { capacity }
    function Sub_005B3DE8: Integer;                                                  { Kind }
    function Sub_005B3DF8: Cardinal;                                                 { RouteA }
    procedure Sub_005B3E08(Value: Cardinal);                                         { set RouteA }
    function Sub_005B3E14: Cardinal;                                                 { RouteB }
    procedure Sub_005B3E24(Value: Cardinal);                                         { set RouteB }
    function Sub_005B3E30: Integer;                                                  { payload size }
    function Sub_005B3E40: Pointer;                                                  { payload }
    function Sub_005B3E48: Boolean;                                                  { complete }
    function Sub_005B3E6C: Boolean;                                                  { begin read bits }
    function Sub_005B3E78: Boolean;                                                  { end read bits }
    function Sub_005B3E84(var Data; Count: Integer): Boolean;                        { read bytes }
    function Sub_005B3ED8(var Value: Boolean): Boolean;                              { read bit }
    function Sub_005B3F08(var Value: Single; const MinValue, MaxValue: Single): Boolean;
    function Sub_005B3F4C(var Value: TAffineVector): Boolean;
    function Sub_005B3F58(var Value: TAffineVector; const MinValue, MaxValue: Single): Boolean;
    function Sub_005B3FA4(var Value: Integer): Boolean;
    function Sub_005B3FB0(var Value: Integer): Boolean;                              { 24-bit }
    function Sub_005B3FC8(var Value: AnsiString): Boolean;                           { Word length }
    function Sub_005B4014(var Value: AnsiString): Boolean;                           { Byte length }
    function Sub_005B4060(var Value: Byte): Boolean;
    function Sub_005B406C(var Value: Boolean): Boolean;
    function Sub_005B4078(var Value: AnsiChar): Boolean;
    procedure Sub_005B4084(Value: Integer);                                          { set read position }
    function Sub_005B40A8: Boolean;
    function Sub_005B40BC: Byte;
    function Sub_005B40D0: AnsiChar;
    function Sub_005B40E4: Boolean;                                                  { bit }
    function Sub_005B40F4(const MinValue, MaxValue: Single): Single;
    function Sub_005B4110(const MinValue, MaxValue: Single): Single;
    function Sub_005B412C: TAffineVector;
    function Sub_005B4134(const MinValue, MaxValue: Single): TAffineVector;
    function Sub_005B4148: Single;
    function Sub_005B415C: Integer;
    function Sub_005B4170: Integer;                                                  { 24-bit }
    function Sub_005B4180: SmallInt;
    function Sub_005B4194: AnsiString;
    function Sub_005B419C: AnsiString;
    function Sub_005B41A4: Word;
    function Sub_005B41B8(ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket): Boolean;   { TCP send }
    function Sub_005B426C(ARouteA, ARouteB: Integer; AClient: TIdUDPClient): Boolean;       { UDP send }
    function Sub_005B42F4(Stream: TStream): Boolean;                                 { save to stream }
    procedure Sub_005B4334(const Count: Integer);                                    { reserve }
    procedure BoundReserve;                                                          { PORT: BoundPackageCounts }
    function BoundRoom: Integer;
    function BoundCount(EntrySize: Integer): Integer;
    function Sub_005B4368(Stream: TStream): Boolean;                                 { load from stream }
    function Sub_005B4458(ASocket: TCustomWinSocket): Boolean;                       { receive from socket }
    procedure Sub_005B4544(Value: Integer);                                          { reset with kind }
    function Sub_005B4568: Boolean;                                                  { begin write bits }
    function Sub_005B4574: Boolean;                                                  { end write bits }
    function Sub_005B4594(const Data; const Count: Integer; Position: Integer): Boolean;
    function Sub_005B4620(const Data; const Count: Integer): Boolean;                { write bytes }
    function Sub_005B468C(const Value: Single): Boolean;
    function Sub_005B46A0(const Value: TAffineVector): Boolean;
    function Sub_005B46AC(const Value: TAffineVector; const MinValue, MaxValue: Single): Boolean;
    function Sub_005B46E0(const Value, MinValue, MaxValue: Single): Boolean;
    function Sub_005B4760(const Value: Boolean): Boolean;
    function Sub_005B4774(const Value: Integer): Boolean;
    function Sub_005B4788(const Value: Integer): Boolean;                            { 24-bit }
    function Sub_005B479C(const Value: SmallInt): Boolean;
    function Sub_005B47B0(const Value: AnsiString): Boolean;
    function Sub_005B47F4(const Value: AnsiString): Boolean;
    function Sub_005B4838(const Value: Byte): Boolean;
    function Sub_005B484C(const Value: AnsiChar): Boolean;
    function Sub_005B4860(const Value: Word): Boolean;
    function Sub_005B4874(const Value: Boolean): Boolean;                            { write bit }
    procedure Sub_005B48B4;                                                          { reset for receive }
    procedure Sub_005B48D8(Source: TXPackage);                                       { assign }
    function Sub_005B4948(Source: TXPackage): Boolean;                               { append payload }
  end;

  TXPackageWriter = class(TXPackage)
  public
    constructor Create;                                                              { 0x5B3D50 }
  end;

var
  G0090435C: TPersistentObjectList;  { package pool }
  { PORT: SingleSendQueue (OC3SyncGuard): set by XLan while it is on. It takes over a package that would be sent at
    once; False: send it at once }
  SendQueueHook: function(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket): Boolean = nil;

function Sub_005B3D08: TXPackageWriter;           { acquire from pool }
procedure Sub_005B3D2C(P: TXPackage);             { release to pool }

implementation

uses debug;

const
  cHeaderSize = 14;

var
  G00904358: Integer = 0;  { unit init counter }

function Sub_005B3D08: TXPackageWriter;
begin
  if G0090435C.Count = 0 then
    Result := TXPackageWriter.Create
  else
    Result := TXPackageWriter(G0090435C.Sub_0089E560);
end;

procedure Sub_005B3D2C(P: TXPackage);
begin
  if P <> nil then
  begin
    if G0090435C.Count < $20 then
      G0090435C.Sub_0089E558(P)
    else
      P.Free;
  end;
end;

{ TXPackageWriter }

constructor TXPackageWriter.Create;
begin
  inherited Create;
  SetLength(FBuffer, cHeaderSize);
  FPosition := cHeaderSize;
  FReadPosition := 0;
end;

{ TXPackage }

destructor TXPackage.Destroy;
begin
  FBuffer := nil;
  inherited Destroy;
end;

function TXPackage.Sub_005B3DD4: Integer;
begin
  Result := High(FBuffer) + 1 - cHeaderSize;
end;

function TXPackage.Sub_005B3DE8: Integer;
begin
  if Pointer(FBuffer) <> nil then Result := PXPackageHeader(FBuffer)^.Kind else Result := 0;
end;

function TXPackage.Sub_005B3DF8: Cardinal;
begin
  if Pointer(FBuffer) <> nil then Result := PXPackageHeader(FBuffer)^.RouteA else Result := 0;
end;

procedure TXPackage.Sub_005B3E08(Value: Cardinal);
begin
  if Pointer(FBuffer) <> nil then PXPackageHeader(FBuffer)^.RouteA := Value;
end;

function TXPackage.Sub_005B3E14: Cardinal;
begin
  if Pointer(FBuffer) <> nil then Result := PXPackageHeader(FBuffer)^.RouteB else Result := 0;
end;

procedure TXPackage.Sub_005B3E24(Value: Cardinal);
begin
  if Pointer(FBuffer) <> nil then PXPackageHeader(FBuffer)^.RouteB := Value;
end;

function TXPackage.Sub_005B3E30: Integer;
begin
  if Pointer(FBuffer) <> nil then Result := PXPackageHeader(FBuffer)^.PayloadSize else Result := 0;
end;

function TXPackage.Sub_005B3E40: Pointer;
begin
  Result := Pointer(PtrUInt(Pointer(FBuffer)) + cHeaderSize);
end;

function TXPackage.Sub_005B3E48: Boolean;
begin
  Result := (FPosition >= cHeaderSize) and (FPosition = Sub_005B3E30 + cHeaderSize);
end;

function TXPackage.Sub_005B3E6C: Boolean;
begin
  FBitMask := 0;
  FBitAccumulator := 0;
  Result := True;
end;

function TXPackage.Sub_005B3E78: Boolean;
begin
  FBitMask := 0;
  FBitAccumulator := 0;
  Result := True;
end;

function TXPackage.Sub_005B3E84(var Data; Count: Integer): Boolean;
var
  I: Integer;
  Dest: PByte;
begin
  Result := False;
  if (FReadPosition >= 0) and (FReadPosition + Count <= Sub_005B3E30) then
  begin
    Dest := @Data;
    for I := Count - 1 downto 0 do
      PByte(PtrUInt(Dest) + PtrUInt(I))^ := FBuffer[FReadPosition + cHeaderSize + I];
    Inc(FReadPosition, Count);
    Result := True;
  end;
end;

function TXPackage.Sub_005B3ED8(var Value: Boolean): Boolean;
begin
  Result := True;
  if FBitMask < 1 then
  begin
    Result := Sub_005B4060(FBitAccumulator);
    if not Result then Exit;
    FBitMask := 1;
  end;
  Value := (FBitAccumulator and FBitMask) <> 0;
  FBitMask := Byte(FBitMask shl 1);
end;

function TXPackage.Sub_005B3F08(var Value: Single; const MinValue, MaxValue: Single): Boolean;
var
  PackedValue: Word;
begin
  Result := Sub_005B3E84(PackedValue, 2);
  if Result then
    Value := (MaxValue - MinValue) * (PackedValue / 65535.0) + MinValue;
end;

function TXPackage.Sub_005B3F4C(var Value: TAffineVector): Boolean;
begin
  Result := Sub_005B3E84(Value, 12);
end;

function TXPackage.Sub_005B3F58(var Value: TAffineVector; const MinValue, MaxValue: Single): Boolean;
var
  PackedValue: TVector3w;
  V: TAffineVector;
begin
  Result := Sub_005B3E84(PackedValue, 6);
  if Result then
  begin
    Sub_004A870C(PackedValue, V, MinValue, MaxValue);
    Value := V;
  end;
end;

function TXPackage.Sub_005B3FA4(var Value: Integer): Boolean;
begin
  Result := Sub_005B3E84(Value, 4);
end;

function TXPackage.Sub_005B3FB0(var Value: Integer): Boolean;
begin
  Result := Sub_005B3E84(Value, 3);
  Value := Value and $FFFFFF;
end;

function TXPackage.Sub_005B3FC8(var Value: AnsiString): Boolean;
var
  Count: Word;
begin
  Result := Sub_005B3E84(Count, 2);
  if Result then
  begin
    SetLength(Value, Count);
    if Count > 0 then Result := Sub_005B3E84(PAnsiChar(Value)^, Count);
  end;
end;

function TXPackage.Sub_005B4014(var Value: AnsiString): Boolean;
var
  Count: Byte;
begin
  Result := Sub_005B3E84(Count, 1);
  if Result then
  begin
    SetLength(Value, Count);
    if Count > 0 then Result := Sub_005B3E84(PAnsiChar(Value)^, Count);
  end;
end;

function TXPackage.Sub_005B4060(var Value: Byte): Boolean;
begin
  Result := Sub_005B3E84(Value, 1);
end;

function TXPackage.Sub_005B406C(var Value: Boolean): Boolean;
begin
  Result := Sub_005B3E84(Value, 1);
end;

function TXPackage.Sub_005B4078(var Value: AnsiChar): Boolean;
begin
  Result := Sub_005B3E84(Value, 1);
end;

procedure TXPackage.Sub_005B4084(Value: Integer);
begin
  if Sub_005B3E48 and (Value < Sub_005B3E30) then FReadPosition := Value;
end;

{ The value getters below leave the result undefined when the read fails, as the original (uninitialised stack). }

function TXPackage.Sub_005B40A8: Boolean;
begin
  Result := False;
  Sub_005B3E84(Result, 1);
end;

function TXPackage.Sub_005B40BC: Byte;
begin
  Result := 0;
  Sub_005B3E84(Result, 1);
end;

function TXPackage.Sub_005B40D0: AnsiChar;
begin
  Result := #0;
  Sub_005B3E84(Result, 1);
end;

function TXPackage.Sub_005B40E4: Boolean;
begin
  Result := False;
  Sub_005B3ED8(Result);
end;

function TXPackage.Sub_005B40F4(const MinValue, MaxValue: Single): Single;
begin
  Result := 0;
  Sub_005B3F08(Result, MinValue, MaxValue);
end;

function TXPackage.Sub_005B4110(const MinValue, MaxValue: Single): Single;
begin
  Result := 0;
  Sub_005B3F08(Result, MinValue, MaxValue);
end;

function TXPackage.Sub_005B412C: TAffineVector;
begin
  Sub_005B3F4C(Result);
end;

function TXPackage.Sub_005B4134(const MinValue, MaxValue: Single): TAffineVector;
begin
  Sub_005B3F58(Result, MinValue, MaxValue);
end;

function TXPackage.Sub_005B4148: Single;
begin
  Result := 0;
  Sub_005B3E84(Result, 4);
end;

function TXPackage.Sub_005B415C: Integer;
begin
  Result := 0;
  Sub_005B3E84(Result, 4);
end;

function TXPackage.Sub_005B4170: Integer;
var
  Value: Integer;
begin
  Value := 0;
  Sub_005B3FB0(Value);
  Result := Value;
end;

function TXPackage.Sub_005B4180: SmallInt;
begin
  Result := 0;
  Sub_005B3E84(Result, 2);
end;

function TXPackage.Sub_005B4194: AnsiString;
begin
  Sub_005B3FC8(Result);
end;

function TXPackage.Sub_005B419C: AnsiString;
begin
  Sub_005B4014(Result);
end;

function TXPackage.Sub_005B41A4: Word;
begin
  Result := 0;
  Sub_005B3E84(Result, 2);
end;

function TXPackage.Sub_005B41B8(ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket): Boolean;
var
  SaveA, SaveB: Cardinal;
  H: PXPackageHeader;
  Left, W: Integer;
begin
  Result := False;
  if Assigned(SendQueueHook) and Sub_005B3E48 and SendQueueHook(Self, ARouteA, ARouteB, ASocket) then   { PORT }
    Exit(True);
  try
    if Sub_005B3E48 then
    begin
      H := PXPackageHeader(FBuffer);
      SaveA := H^.RouteA;
      SaveB := H^.RouteB;
      H^.RouteA := Cardinal(ARouteA);
      H^.RouteB := Cardinal(ARouteB);
      Left := FPosition;
      repeat
        W := ASocket.SendBuf(FBuffer[FPosition - Left], Left);
        if W = -1 then W := 0;
        Left := Left - W;
      until (Left <= 0) or not ASocket.Connected;
      H^.RouteA := SaveA;
      H^.RouteB := SaveB;
      Result := True;
    end;
  except
  end;
end;

function TXPackage.Sub_005B426C(ARouteA, ARouteB: Integer; AClient: TIdUDPClient): Boolean;
var
  SaveA, SaveB: Cardinal;
  H: PXPackageHeader;
begin
  Result := False;
  try
    if Sub_005B3E48 then
    begin
      H := PXPackageHeader(FBuffer);
      SaveA := H^.RouteA;
      SaveB := H^.RouteB;
      H^.RouteA := Cardinal(ARouteA);
      H^.RouteB := Cardinal(ARouteB);
      AClient.SendBuffer(FBuffer[0], FPosition);
      H^.RouteA := SaveA;
      H^.RouteB := SaveB;
      Result := True;
    end
    else
      Result := False;
  except
  end;
end;

function TXPackage.Sub_005B42F4(Stream: TStream): Boolean;
var
  Written: Integer;
begin
  Result := True;
  if Sub_005B3E30 > 0 then
  begin
    Written := Stream.Write(FBuffer[0], Sub_005B3E30 + cHeaderSize);
    { as the original: compared with the payload size only }
    Result := Written = Sub_005B3E30;
  end;
end;

procedure TXPackage.Sub_005B4334(const Count: Integer);
begin
  if Count > Sub_005B3DD4 then SetLength(FBuffer, Count * 2 + cHeaderSize);
end;

{ PORT: BoundPackageCounts. The size in the header of a received package is not trusted. The original doubles it for the
  buffer: from $3FFFFFF9 on that is no positive number any more, and a size a little below asks for more memory than the
  program has. Its exception ends in the except below, the buffer stays small, and the next receive writes behind it.
  Here a usual package gets its buffer as before; that of a bigger one grows with the bytes that came. }
const
  cBoundReserve = $1000000;

procedure TXPackage.BoundReserve;
begin
  if Sub_005B3E30 <= cBoundReserve then Sub_005B4334(Sub_005B3E30);
end;

{ the bytes that may be received now: the rest of the package, but no more than there is room for }
function TXPackage.BoundRoom: Integer;
begin
  if (FPosition > High(FBuffer)) and (FPosition - cHeaderSize < Sub_005B3E30) then Sub_005B4334(FPosition);
  Result := Sub_005B3E30 - (FPosition - cHeaderSize);
  if Result > High(FBuffer) + 1 - FPosition then Result := High(FBuffer) + 1 - FPosition;
end;

{ reads the number of entries that follow; no more than the rest of the package can hold, when each takes at least
  EntrySize bytes. The original does as many rounds as the number says, also without anything left to read }
function TXPackage.BoundCount(EntrySize: Integer): Integer;
var
  Most: Integer;
begin
  Result := Sub_005B415C;
  Most := (Sub_005B3E30 - FReadPosition) div EntrySize;
  if Result > Most then Result := Most;
end;

function TXPackage.Sub_005B4368(Stream: TStream): Boolean;
var
  Count, Room: Integer;
  Cut: Boolean;
begin
  Result := False;
  try
    if Sub_005B3E48 then Sub_005B48B4;
    if FPosition < cHeaderSize then
    begin
      Count := Stream.Read(FBuffer[FPosition], cHeaderSize - FPosition);
      if Count > 0 then Inc(FPosition, Count);
      if FPosition = cHeaderSize then
      begin
        FReadPosition := 0;
        if Sub_005B3E30 < 0 then PXPackageHeader(FBuffer)^.PayloadSize := 0;
        BoundReserve;   { PORT: BoundPackageCounts; the original reserves the size of the header at once }
      end;
    end;
    if FPosition >= cHeaderSize then
    begin
      Sub_008CE250(Sub_005B3E30 >= FPosition - cHeaderSize, '');
      repeat                                { PORT: BoundPackageCounts; once, but for a package without its whole buffer }
        Room := BoundRoom;
        Cut := Room < Sub_005B3E30 + cHeaderSize - FPosition;
        Count := Stream.Read(FBuffer[FPosition], Room);
        if Count > 0 then Inc(FPosition, Count);
      until not Cut or (Count <= 0);
    end;
    Result := Sub_005B3E48;
  except
  end;
end;

function TXPackage.Sub_005B4458(ASocket: TCustomWinSocket): Boolean;
var
  W: Integer;
begin
  Result := False;
  try
    if Sub_005B3E48 then Sub_005B48B4;
    if FPosition < cHeaderSize then
    begin
      W := ASocket.ReceiveBuf(FBuffer[FPosition], cHeaderSize - FPosition);
      if W > 0 then Inc(FPosition, W);
      if FPosition = cHeaderSize then
      begin
        FReadPosition := 0;
        if Sub_005B3E30 < 0 then PXPackageHeader(FBuffer)^.PayloadSize := 0;
        BoundReserve;   { PORT: BoundPackageCounts; the original reserves the size of the header at once }
      end;
    end;
    if FPosition >= cHeaderSize then
    begin
      Sub_008CE250(Sub_005B3E30 >= FPosition - cHeaderSize, '');
      W := ASocket.ReceiveBuf(FBuffer[FPosition], BoundRoom);            { PORT: BoundPackageCounts }
      if W > 0 then Inc(FPosition, W);
    end;
    Result := Sub_005B3E48;
  except
  end;
end;

procedure TXPackage.Sub_005B4544(Value: Integer);
var
  H: PXPackageHeader;
begin
  H := PXPackageHeader(FBuffer);
  H^.PayloadSize := 0;
  H^.Kind := Word(Value);
  H^.RouteA := 0;
  H^.RouteB := 0;
  FPosition := cHeaderSize;
  FReadPosition := 0;
end;

function TXPackage.Sub_005B4568: Boolean;
begin
  FBitAccumulator := 0;
  FBitMask := 0;
  Result := True;
end;

function TXPackage.Sub_005B4574: Boolean;
begin
  Result := True;
  if FBitMask <> 0 then
  begin
    Result := Sub_005B4838(FBitAccumulator);
    FBitAccumulator := 0;
    FBitMask := 0;
  end;
end;

function TXPackage.Sub_005B4594(const Data; const Count: Integer; Position: Integer): Boolean;
var
  I: Integer;
  Source: PByte;
begin
  if not Sub_005B3E48 then
    Result := False
  else if FPosition < Position then
    Result := False
  else
  begin
    if Sub_005B3DD4 < Count + Position then Sub_005B4334(Count + Position);
    Source := @Data;
    for I := Count - 1 downto 0 do
      FBuffer[Position + I] := PByte(PtrUInt(Source) + PtrUInt(I))^;
    Inc(Position, Count);
    if PXPackageHeader(FBuffer)^.PayloadSize < Position - cHeaderSize then
    begin
      PXPackageHeader(FBuffer)^.PayloadSize := Position - cHeaderSize;
      FPosition := Position;
    end;
    Result := True;
  end;
end;

function TXPackage.Sub_005B4620(const Data; const Count: Integer): Boolean;
var
  I: Integer;
  Source: PByte;
begin
  if not Sub_005B3E48 then
    Result := False
  else
  begin
    if Sub_005B3DD4 < FPosition + Count then Sub_005B4334(FPosition + Count);
    Source := @Data;
    for I := Count - 1 downto 0 do
      FBuffer[FPosition + I] := PByte(PtrUInt(Source) + PtrUInt(I))^;
    Inc(FPosition, Count);
    PXPackageHeader(FBuffer)^.PayloadSize := FPosition - cHeaderSize;
    Result := True;
  end;
end;

function TXPackage.Sub_005B468C(const Value: Single): Boolean;
begin
  Result := Sub_005B4620(Value, 4);
end;

function TXPackage.Sub_005B46A0(const Value: TAffineVector): Boolean;
begin
  Result := Sub_005B4620(Value, 12);
end;

function TXPackage.Sub_005B46AC(const Value: TAffineVector; const MinValue, MaxValue: Single): Boolean;
var
  PackedValue: TVector3w;
begin
  Sub_004A86C8(Value, PackedValue, MinValue, MaxValue);
  Result := Sub_005B4620(PackedValue, 6);
end;

function TXPackage.Sub_005B46E0(const Value, MinValue, MaxValue: Single): Boolean;
var
  Normalized, Scaled: Single;
  PackedValue: Word;
begin
  Normalized := (Value - MinValue) / (MaxValue - MinValue);
  if Normalized > 1.0 then
    Normalized := 1.0
  else if Normalized < 0.0 then
    Normalized := 0;
  Scaled := Normalized * 65535.0;
  PackedValue := Word(Sub_004A6A5C(Scaled));
  Result := Sub_005B4620(PackedValue, 2);
end;

function TXPackage.Sub_005B4760(const Value: Boolean): Boolean;
begin
  Result := Sub_005B4620(Value, 1);
end;

function TXPackage.Sub_005B4774(const Value: Integer): Boolean;
begin
  Result := Sub_005B4620(Value, 4);
end;

function TXPackage.Sub_005B4788(const Value: Integer): Boolean;
begin
  Result := Sub_005B4620(Value, 3);
end;

function TXPackage.Sub_005B479C(const Value: SmallInt): Boolean;
begin
  Result := Sub_005B4620(Value, 2);
end;

function TXPackage.Sub_005B47B0(const Value: AnsiString): Boolean;
var
  Count: Integer;
begin
  Count := Length(Value);
  if Count > 65535 then Count := 65535;
  Result := Sub_005B4860(Word(Count));
  if Result and (Count > 0) then Result := Sub_005B4620(PAnsiChar(Value)^, Count);
end;

function TXPackage.Sub_005B47F4(const Value: AnsiString): Boolean;
var
  Count: Integer;
begin
  Count := Length(Value);
  if Count > 255 then Count := 255;
  Result := Sub_005B4838(Byte(Count));
  if Result and (Count > 0) then Result := Sub_005B4620(PAnsiChar(Value)^, Count);
end;

function TXPackage.Sub_005B4838(const Value: Byte): Boolean;
begin
  Result := Sub_005B4620(Value, 1);
end;

function TXPackage.Sub_005B484C(const Value: AnsiChar): Boolean;
begin
  Result := Sub_005B4620(Value, 1);
end;

function TXPackage.Sub_005B4860(const Value: Word): Boolean;
begin
  Result := Sub_005B4620(Value, 2);
end;

function TXPackage.Sub_005B4874(const Value: Boolean): Boolean;
begin
  Result := True;
  if FBitMask = 0 then FBitMask := 1;
  if Value then
    FBitAccumulator := FBitAccumulator or FBitMask
  else
    FBitAccumulator := FBitAccumulator and not FBitMask;
  FBitMask := Byte(FBitMask shl 1);
  if FBitMask = 0 then
  begin
    Result := Sub_005B4838(FBitAccumulator);
    FBitAccumulator := 0;
    FBitMask := 0;
  end;
end;

procedure TXPackage.Sub_005B48B4;
var
  H: PXPackageHeader;
begin
  H := PXPackageHeader(FBuffer);
  H^.PayloadSize := 0;
  H^.Kind := 0;
  H^.RouteA := 0;
  H^.RouteB := 0;
  FPosition := 0;
  FReadPosition := -1;
end;

procedure TXPackage.Sub_005B48D8(Source: TXPackage);
begin
  if Source = Self then Exit;
  if Source = nil then
  begin
    Sub_005B4544(0);
    Exit;
  end;
  if High(FBuffer) < Source.FPosition then
  begin
    FBuffer := nil;
    Sub_005B4334(Source.FPosition);
  end;
  Move(Source.FBuffer[0], FBuffer[0], Source.FPosition);
  FPosition := Source.FPosition;
  FReadPosition := Source.FReadPosition;
  FTag := Source.FTag;
  FBitAccumulator := Source.FBitAccumulator;
  FBitMask := Source.FBitMask;
end;

function TXPackage.Sub_005B4948(Source: TXPackage): Boolean;
begin
  Result := Sub_005B4620(Source.Sub_005B3E40^, Source.Sub_005B3E30);
end;

initialization
  Dec(G00904358);
  if G00904358 = -1 then
  begin
    G0090435C := TPersistentObjectList.Create;
    G0090435C.OwnsItems := False;
  end;

finalization
  Inc(G00904358);
  if G00904358 = 0 then
    G0090435C.Sub_0089E1B4;

end.
