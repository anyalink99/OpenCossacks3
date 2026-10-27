unit C3ReplayPackages;

{ Borrowed views of the native TXPackage/TXPackageWriter prefix.
  Never allocate, copy or free a game object through these declarations.
  NativeBoundary methods are retained for compilation and owned fixtures only;
  they are never installed or counted as recovered game code. }

interface

type
  TPackageBytes = array of Byte;
  TPackageByteArray = array[0..$3FFFFFFF] of Byte;
  PPackageByteArray = ^TPackageByteArray;
  TPackageHeader = packed record
    PayloadSize: Integer;
    Unknown: array[0..9] of Byte;
  end;
  PPackageHeader = ^TPackageHeader;
  TPackagePositionPrefix = packed record
    Unknown: array[0..11] of Byte;
    Position: Integer;
  end;
  PPackagePositionPrefix = ^TPackagePositionPrefix;
  TXPackageView = class
  protected
    FUnknown04: Cardinal;
    FBuffer: TPackageBytes;
    FPosition: Integer;
    FUnknown10: Cardinal;
    FBitAccumulator: Byte;
    FBitMask: Byte;
    FUnknown16: Word;
  public
    function Capacity: Integer;
    function DataSize: Integer;
    function CanWrite: Boolean;
    procedure Reserve(const Count: Integer);
    function WriteBytes(const Data; const Count: Integer): Boolean;
    function BeginBitFields: Boolean;
    function EndBitFields: Boolean;
    function WriteByte(const Value: Byte): Boolean;
    function WriteBoolean(const Value: Boolean): Boolean;
    function WriteInteger(const Value: Integer): Boolean;
    function WriteInt24(const Value: Integer): Boolean;
    function WriteFloat(const Value: Single): Boolean;
    function WriteBit(const Value: Boolean): Boolean;
    procedure InitializeOwnedFixture;
    property PacketTag: Cardinal read FUnknown04;
    property Bytes: TPackageBytes read FBuffer;
    property BufferCapacity: Integer read Capacity write Reserve;
  end;

implementation

function TXPackageView.Capacity: Integer;
begin
  Result := High(FBuffer) + 1 - 14;
end;

function TXPackageView.DataSize: Integer;
begin
  if Pointer(FBuffer) <> nil then Result := PPackageHeader(FBuffer).PayloadSize
  else Result := 0;
end;

function TXPackageView.CanWrite: Boolean;
begin
  Result := (FPosition >= 14) and (FPosition = DataSize + 14);
end;

procedure TXPackageView.Reserve(const Count: Integer);
begin
  if Count > Capacity then SetLength(FBuffer, Count * 2 + 14);
end;

function TXPackageView.WriteBytes(const Data; const Count: Integer): Boolean;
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

function TXPackageView.BeginBitFields: Boolean;
begin
  FBitAccumulator := 0;
  FBitMask := 0;
  Result := True;
end;

function TXPackageView.EndBitFields: Boolean;
begin
  Result := True;
  if FBitMask <> 0 then begin
    Result := WriteByte(FBitAccumulator);
    FBitAccumulator := 0;
    FBitMask := 0;
  end;
end;

function TXPackageView.WriteByte(const Value: Byte): Boolean;
begin Result := WriteBytes(Value, 1); end;

function TXPackageView.WriteBoolean(const Value: Boolean): Boolean;
begin Result := WriteBytes(Value, 1); end;

function TXPackageView.WriteInteger(const Value: Integer): Boolean;
begin Result := WriteBytes(Value, 4); end;

function TXPackageView.WriteInt24(const Value: Integer): Boolean;
begin Result := WriteBytes(Value, 3); end;

function TXPackageView.WriteFloat(const Value: Single): Boolean;
begin Result := WriteBytes(Value, 4); end;

function TXPackageView.WriteBit(const Value: Boolean): Boolean;
begin
  Result := True;
  if FBitMask = 0 then FBitMask := 1;
  if Value then FBitAccumulator := FBitAccumulator or FBitMask
  else FBitAccumulator := FBitAccumulator and not FBitMask;
  FBitMask := FBitMask shl 1;
  if FBitMask = 0 then begin
    Result := WriteByte(FBitAccumulator);
    FBitAccumulator := 0;
    FBitMask := 0;
  end;
end;

procedure TXPackageView.InitializeOwnedFixture;
begin
  SetLength(FBuffer, 64);
  FillChar(FBuffer[0], Length(FBuffer), 0);
  FPosition := 14;
  FBitAccumulator := 0;
  FBitMask := 0;
end;

end.
