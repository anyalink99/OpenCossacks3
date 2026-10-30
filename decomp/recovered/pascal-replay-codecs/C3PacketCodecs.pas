unit C3PacketCodecs;
interface
uses Classes, SysUtils, C3ReplayPackages;
type
  TPacketVector = array[0..2] of Single;
  TPacketPackedVector = array[0..2] of Word;
  TWireHeader = packed record
    PayloadSize: Integer;
    Kind: Word;
    RouteA, RouteB: Cardinal;
  end;
  PWireHeader = ^TWireHeader;
  TPacketWire = class
  protected
    FUnknown04: Cardinal;
    FBuffer: TPackageBytes;
    FPosition, FUnknown10: Integer;
    FBitAccumulator, FBitMask: Byte;
    FUnknown16: Word;
  public
    property PacketTag: Cardinal read FUnknown04 write FUnknown04;
    function Capacity: Integer;
    function CanWrite: Boolean;
    procedure Reserve(const Count: Integer);
    function WriteBytes(const Data; const Count: Integer): Boolean;
    function WriteByte(const Value: Byte): Boolean;
    property BufferCapacity: Integer read Capacity write Reserve;
    function Kind: Integer;
    function DataSize: Integer;
    function RouteA: Cardinal;
    function RouteB: Cardinal;
    procedure SetRouteB(Value: Cardinal);
    function Payload: Pointer;
    function BeginReadBits: Boolean;
    function EndReadBits: Boolean;
    function ReadTo(const Data: Pointer; const Count: Integer): Boolean;
    function ReadBitTo(var Value: Boolean): Boolean;
    function ReadPackedFloatTo(var Value: Single; const MinValue, MaxValue: Single): Boolean;
    function ReadVectorTo(var Value: TPacketVector): Boolean;
    function ReadPackedVectorTo(var Value: TPacketVector; const MinValue, MaxValue: Single): Boolean;
    function ReadIntegerTo(var Value: Integer): Boolean;
    function ReadInt24To(var Value: Integer): Boolean;
    function ReadStringTo(var Value: AnsiString): Boolean;
    function ReadShortStringTo(var Value: AnsiString): Boolean;
    function ReadByteTo(var Value: Byte): Boolean;
    function ReadBooleanTo(var Value: Boolean): Boolean;
    function ReadCharTo(var Value: AnsiChar): Boolean;
    procedure SetReadPosition(Value: Integer);
    function ReadBoolean: Boolean;
    function ReadByte: Byte;
    function ReadChar: AnsiChar;
    function ReadBit: Boolean;
    function ReadPackedFloat(const MinValue, MaxValue: Single): Single;
    function ReadVector: TPacketVector;
    function ReadPackedVector(const MinValue, MaxValue: Single): TPacketVector;
    function ReadFloat: Single;
    function ReadInteger: Integer;
    function ReadSmallInt: SmallInt;
    function ReadString: AnsiString;
    function ReadShortString: AnsiString;
    function ReadWord: Word;
    function SaveToStream(Stream: TStream): Boolean;
    function LoadFromStream(Stream: TStream): Boolean;
    procedure ResetPacket(Value: Integer);
    function WriteAt(const Data; const Count: Integer; Position: Integer): Boolean;
    function WriteVector(const Value: TPacketVector): Boolean;
    function WritePackedVector(const Value: TPacketVector; const MinValue, MaxValue: Single): Boolean;
    function WriteSmallInt(const Value: SmallInt): Boolean;
    function WriteString(const Value: AnsiString): Boolean;
    function WriteShortString(const Value: AnsiString): Boolean;
    function WriteChar(const Value: AnsiChar): Boolean;
    function WriteWord(const Value: Word): Boolean;
    procedure ResetRead;
    procedure AssignPacket(Source: TPacketWire);
    function WritePacket(Source: TPacketWire): Boolean;
  end;
  TPacketWriter = class(TPacketWire)
    constructor Create;
  end;
type TPacketFixtureHook = function(const Operation: ShortString; Packet: TPacketWire; Data: Pointer; Count: Integer): Integer;
var PacketFixtureHook: TPacketFixtureHook;
procedure UnpackVector(const PackedValue: TPacketPackedVector; var Value: TPacketVector; const MinValue, MaxValue: Single);
function PackVector(const Value: TPacketVector; const MinValue, MaxValue: Single): TPacketPackedVector;
procedure PacketAssert(Value: Boolean; const Message: AnsiString);
function UniqueBuffer(var Value: AnsiString): PChar;
implementation
constructor TPacketWriter.Create;
begin SetLength(FBuffer,14); FPosition := 14; FUnknown10 := 0; end;
function UniqueBuffer(var Value: AnsiString): PChar;
begin UniqueString(Value); Result := PChar(Value); end;
procedure UnpackVector(const PackedValue: TPacketPackedVector; var Value: TPacketVector; const MinValue, MaxValue: Single);
begin raise Exception.Create('Retained native packed-vector conversion'); end;
function PackVector(const Value: TPacketVector; const MinValue, MaxValue: Single): TPacketPackedVector;
begin raise Exception.Create('Retained native packed-vector conversion'); end;
procedure PacketAssert(Value: Boolean; const Message: AnsiString);
begin Assert(Value, Message); end;

function TPacketWire.Kind: Integer;
var H: PWireHeader;
begin H := PWireHeader(FBuffer); if H <> nil then Result := H.Kind else Result := 0; end;
function TPacketWire.DataSize: Integer;
var H: PWireHeader;
begin H := PWireHeader(FBuffer); if H <> nil then Result := H.PayloadSize else Result := 0; end;
function TPacketWire.RouteA: Cardinal;
var H: PWireHeader;
begin H := PWireHeader(FBuffer); if H <> nil then Result := H.RouteA else Result := 0; end;
function TPacketWire.RouteB: Cardinal;
var H: PWireHeader;
begin H := PWireHeader(FBuffer); if H <> nil then Result := H.RouteB else Result := 0; end;
procedure TPacketWire.SetRouteB(Value: Cardinal);
var H: PWireHeader;
begin H := PWireHeader(FBuffer); if H <> nil then H.RouteB := Value; end;
function TPacketWire.Payload: Pointer;
begin Result := Pointer(Integer(FBuffer) + 14); end;
function TPacketWire.BeginReadBits: Boolean;
begin FBitMask := 0; FBitAccumulator := 0; Result := True; end;
function TPacketWire.EndReadBits: Boolean;
begin FBitMask := 0; FBitAccumulator := 0; Result := True; end;
function TPacketWire.ReadTo(const Data: Pointer; const Count: Integer): Boolean;
begin
  if not Assigned(PacketFixtureHook) then raise Exception.Create('Retained native packet ReadTo');
  Result := Boolean(PacketFixtureHook('ReadTo',Self,Data,Count));
end;
function TPacketWire.ReadBitTo(var Value: Boolean): Boolean;
begin
  Result := True;
  if FBitMask < 1 then begin
    Result := ReadByteTo(FBitAccumulator);
    if not Result then Exit;
    FBitMask := 1;
  end;
  Value := (FBitAccumulator and FBitMask) <> 0;
  FBitMask := FBitMask shl 1;
end;
function TPacketWire.ReadPackedFloatTo(var Value: Single; const MinValue, MaxValue: Single): Boolean;
var PackedValue: Word;
begin
  Result := ReadTo(@PackedValue, 2);
  if Result then Value := (PackedValue / 65535) * (MaxValue-MinValue) + MinValue;
end;
function TPacketWire.ReadVectorTo(var Value: TPacketVector): Boolean;
begin Result := ReadTo(@Value, 12); end;
function TPacketWire.ReadPackedVectorTo(var Value: TPacketVector; const MinValue, MaxValue: Single): Boolean;
var PackedValue: TPacketPackedVector; V: TPacketVector;
begin Result := ReadTo(@PackedValue,6); if Result then begin UnpackVector(PackedValue,V,MinValue,MaxValue); Value := V; end; end;
function TPacketWire.ReadIntegerTo(var Value: Integer): Boolean;
begin Result := ReadTo(@Value,4); end;
function TPacketWire.ReadInt24To(var Value: Integer): Boolean;
begin Result := ReadTo(@Value,3); Value := Value and $FFFFFF; end;
function TPacketWire.ReadStringTo(var Value: AnsiString): Boolean;
var Count: Word;
begin
  Result := ReadTo(@Count,2);
  if Result then begin
    SetLength(Value, Count);
    if Count > 0 then Result := ReadTo(UniqueBuffer(Value),Count);
  end;
end;
function TPacketWire.ReadShortStringTo(var Value: AnsiString): Boolean;
var Count: Byte;
begin
  Result := ReadTo(@Count,1);
  if Result then begin
    SetLength(Value, Count);
    if Count > 0 then Result := ReadTo(UniqueBuffer(Value),Count);
  end;
end;
function TPacketWire.ReadByteTo(var Value: Byte): Boolean;
begin Result := ReadTo(@Value,1); end;
function TPacketWire.ReadBooleanTo(var Value: Boolean): Boolean;
begin Result := ReadTo(@Value,1); end;
function TPacketWire.ReadCharTo(var Value: AnsiChar): Boolean;
begin Result := ReadTo(@Value,1); end;
procedure TPacketWire.SetReadPosition(Value: Integer);
begin if CanWrite and (Value < DataSize) then FUnknown10 := Value; end;
function TPacketWire.ReadBoolean: Boolean; begin ReadTo(@Result,1); end;
function TPacketWire.ReadByte: Byte; begin ReadTo(@Result,1); end;
function TPacketWire.ReadChar: AnsiChar; begin ReadTo(@Result,1); end;
function TPacketWire.ReadBit: Boolean; begin ReadBitTo(Result); end;
function TPacketWire.ReadPackedFloat(const MinValue, MaxValue: Single): Single;
begin ReadPackedFloatTo(Result,MinValue,MaxValue); end;
function TPacketWire.ReadVector: TPacketVector; begin ReadVectorTo(Result); end;
function TPacketWire.ReadPackedVector(const MinValue, MaxValue: Single): TPacketVector; begin ReadPackedVectorTo(Result,MinValue,MaxValue); end;
function TPacketWire.ReadFloat: Single; begin ReadTo(@Result,4); end;
function TPacketWire.ReadInteger: Integer; begin ReadTo(@Result,4); end;
function TPacketWire.ReadSmallInt: SmallInt; begin ReadTo(@Result,2); end;
function TPacketWire.ReadString: AnsiString; begin ReadStringTo(Result); end;
function TPacketWire.ReadShortString: AnsiString; begin ReadShortStringTo(Result); end;
function TPacketWire.ReadWord: Word; begin ReadTo(@Result,2); end;
function TPacketWire.SaveToStream(Stream: TStream): Boolean;
var Count: Integer;
begin
  Result := True;
  if DataSize > 0 then begin
    Result := Stream.Write(FBuffer[0],DataSize+14) = DataSize;
  end;
end;
function TPacketWire.LoadFromStream(Stream: TStream): Boolean;
begin
  if not Assigned(PacketFixtureHook) then raise Exception.Create('Retained native packet LoadFromStream');
  Result := Boolean(PacketFixtureHook('LoadFromStream',Self,Pointer(Stream),0));
end;
procedure TPacketWire.ResetPacket(Value: Integer);
var H: PWireHeader;
begin
  H := PWireHeader(FBuffer);
  H.PayloadSize := 0; H.Kind := Value; H.RouteA := 0; H.RouteB := 0;
  FPosition := 14; FUnknown10 := 0;
end;
function TPacketWire.WriteAt(const Data; const Count: Integer; Position: Integer): Boolean;
var I: Integer; Source: PByte;
begin
  if not CanWrite then Result := False
  else if FPosition < Position then Result := False
  else begin
    if Capacity < Count+Position then Reserve(Count+Position);
    Source := @Data;
    for I := Count-1 downto 0 do FBuffer[Position+I] := PByte(Integer(Source)+I)^;
    Inc(Position,Count);
    with PWireHeader(FBuffer)^ do
      if PayloadSize < Position-14 then begin PayloadSize := Position-14; FPosition := Position; end;
    Result := True;
  end;
end;
function TPacketWire.WriteVector(const Value: TPacketVector): Boolean;
begin Result := WriteBytes(Value,12); end;
function TPacketWire.WritePackedVector(const Value: TPacketVector; const MinValue, MaxValue: Single): Boolean;
var PackedValue: TPacketPackedVector;
begin PackedValue := PackVector(Value,MinValue,MaxValue); Result := WriteBytes(PackedValue,6); end;
function TPacketWire.WriteSmallInt(const Value: SmallInt): Boolean; begin Result := WriteBytes(Value,2); end;
function TPacketWire.WriteString(const Value: AnsiString): Boolean;
var Count: Integer;
begin
  Count := Length(Value); if Count > 65535 then Count := 65535;
  Result := WriteWord(Count);
  if Result and (Count > 0) then Result := WriteBytes(PChar(Value)^,Count);
end;
function TPacketWire.WriteShortString(const Value: AnsiString): Boolean;
var Count: Integer;
begin
  Count := Length(Value); if Count > 255 then Count := 255;
  Result := WriteByte(Count);
  if Result and (Count > 0) then Result := WriteBytes(PChar(Value)^,Count);
end;
function TPacketWire.WriteChar(const Value: AnsiChar): Boolean; begin Result := WriteBytes(Value,1); end;
function TPacketWire.WriteWord(const Value: Word): Boolean; begin Result := WriteBytes(Value,2); end;
procedure TPacketWire.ResetRead;
var H: PWireHeader;
begin
  H := PWireHeader(FBuffer); H.PayloadSize := 0; H.Kind := 0; H.RouteA := 0; H.RouteB := 0;
  FPosition := 0; FUnknown10 := -1;
end;
procedure TPacketWire.AssignPacket(Source: TPacketWire);
begin
  if Source <> Self then begin
    if Source = nil then begin ResetPacket(0); Exit; end;
    if High(FBuffer) < Source.FPosition then begin FBuffer := nil; Reserve(Source.FPosition); end;
    Move(Source.FBuffer[0], FBuffer[0], Source.FPosition);
    FPosition := Source.FPosition; FUnknown10 := Source.FUnknown10; FUnknown04 := Source.FUnknown04;
    FBitAccumulator := Source.FBitAccumulator; FBitMask := Source.FBitMask;
  end;
end;
function TPacketWire.WritePacket(Source: TPacketWire): Boolean;
begin Result := WriteBytes(Source.Payload^,Source.DataSize); end;
function TPacketWire.Capacity: Integer;
begin
  Result := High(FBuffer) + 1 - 14;
end;

function TPacketWire.CanWrite: Boolean;
begin
  Result := (FPosition >= 14) and (FPosition = DataSize + 14);
end;

procedure TPacketWire.Reserve(const Count: Integer);
begin
  if Count > Capacity then SetLength(FBuffer, Count * 2 + 14);
end;

function TPacketWire.WriteBytes(const Data; const Count: Integer): Boolean;
var
  I: Integer;
  Source: PByte;
begin
  if not CanWrite then Result := False
  else begin
  if BufferCapacity < FPosition + Count then
    BufferCapacity := PPackagePositionPrefix(Self).Position + Count;
  Source := @Data;
  for I := Count - 1 downto 0 do
    FBuffer[FPosition + I] := PByte(Integer(Source) + I)^;
  Inc(FPosition, Count);
  with PPackageHeader(FBuffer)^ do PayloadSize := FPosition - 14;
  Result := True;
  end;
end;

function TPacketWire.WriteByte(const Value: Byte): Boolean;
begin Result := WriteBytes(Value, 1); end;

end.
