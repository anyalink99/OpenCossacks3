unit XRecordPackage;

interface

uses SysUtils, OSWGeometry, Classes, {$IFDEF LINUX}lNet{$ELSE}ScktComp, IdUDPClient{$ENDIF};

const
  PackageHeaderSize = 14;
  MaxPackageSize = 64 * 1024 * 1024; { 64 MiB cap against malformed/overflow packets }
  MaxSendBlockedRetries = 500;       { bounded yield ceiling on WSAEWOULDBLOCK stalls }

type
  PPackageHeader = ^TPackageHeader;
  TPackageHeader = packed record // @size $0E
    Size: Integer; // @offset $00
    Kind: Word; // @offset $04
    Sender: Integer; // @offset $06
    Receiver: Integer; // @offset $0A
  end;

  EXPackageRead = class(Exception);

  TXPackage = class(TObject) // @size $18
  public
    FRecordedTime: Single; // @offset $04
    FData: array of Byte; // @offset $08
    FWritePosition: Integer; // @offset $0C
    FReadPosition: Integer; // @offset $10
    {$IFDEF LINUX}
    FSendRemaining: Integer;
    FSendSocket: TLSocket;
    {$ENDIF}
    FBitData: Byte; // @offset $14
    FBitMask: Byte; // @offset $15
    function GetCommand: Integer; // @addr $5B3DE8
    function GetIDFrom: Integer; // @addr $5B3DF8
    procedure SetIDFrom(Value: Integer); // @addr $5B3E08
    function GetIDTo: Integer; // @addr $5B3E14
    procedure SetIDTo(Value: Integer); // @addr $5B3E24
    function GetSize: Integer; // @addr $5B3E30
    function BeginReadBitFields: Boolean; // @addr $5B3E6C
    function EndReadBitFields: Boolean; // @addr $5B3E78
    function ReadBuffer(var buff; const buffsize: Integer): Boolean; // @addr $5B3E84
    function ReadBoolean: Boolean; overload; // @addr $5B40A8
    function ReadByte: Byte; overload; // @addr $5B40BC
    function ReadBit: Boolean; overload; // @addr $5B40E4
    function ReadPackedSingle(MinValue, MaxValue: Single): Single; // @addr $5B40F4
    function ReadFloat: Single; overload; // @addr $5B4148
    function ReadInteger: Integer; overload; // @addr $5B415C
    function ReadInt24: Integer; overload; // @addr $5B4170
    function ReadSmallInt: SmallInt; overload; // @addr $5B4180
    function ReadString: AnsiString; overload; // @addr $5B4194
    function ReadShortString: AnsiString; overload; // @addr $5B419C
    function ReadWord: Word; overload; // @addr $5B41A4
    function GetCapacity: Integer; // @addr $5B3DD4
    function GetIsPackage: Boolean; // @addr $5B3E48
    function ReadBit(var Value: Boolean): Boolean; overload; // @addr $5B3ED8 @identity ReadBitValue
    function ReadPackedFloat(var Value: Single; MinValue, MaxValue: Single): Boolean; overload; // @addr $5B3F08 @identity ReadPackedValue
    function ReadInt24(var Value: Integer): Boolean; overload; // @addr $5B3FB0 @identity ReadInt24Value
    function ReadString(var Value: AnsiString): Boolean; overload; // @addr $5B3FC8 @identity ReadStringValue
    function ReadShortString(var Value: AnsiString): Boolean; overload; // @addr $5B4014 @identity ReadShortStringValue
    function ReadByte(var Value: Byte): Boolean; overload; // @addr $5B4060 @identity ReadByteValue
    function ReadShortInt(var Value: ShortInt): Boolean; overload; // @addr $5B406C @identity ReadShortIntValue
    function ReadBoolean(var Value: Boolean): Boolean; overload; // @addr $5B4078 @identity ReadBooleanValue
    function ReadShortInt: ShortInt; overload; // @addr $5B40D0
    function ReadInteger(var Value: Integer): Boolean; overload; // @addr $5B3FA4 @identity ReadIntegerValue
    destructor Destroy; override; // @addr $5B3DA0
    procedure SetPosition(Value: Integer); // @addr $5B4084
    {$IFNDEF LINUX}
    procedure Grow(Count: Integer); // @addr $5B4334
    {$ENDIF}
    constructor Create; // @addr $5B3D50
    {$IFDEF LINUX}
    function WriteDataToSocket(Sender, Receiver: Integer; Socket: TLSocket): Boolean; overload;
    function WriteDataToSocket(Sender, Receiver: Integer; Socket: TLSocket; UDP: TLUDP): Boolean; overload;
    function ResumeDataToSocket(Socket: TLSocket): Boolean;
    {$ELSE}
    function WriteDataToSocket(Sender, Receiver: Integer; Socket: TIdUDPClient): Boolean; overload; // @addr $5B426C @identity WriteDataToUDPSocket
    function WriteDataToSocket(Sender, Receiver: Integer; Socket: TCustomWinSocket): Boolean; overload; // @addr $5B41B8
    {$ENDIF}
    function GetData: PByteVector; // @addr $5B3E40
    function WriteDataToStream(Stream: TStream): Boolean; // @addr $5B42F4
    {$IFNDEF LINUX}
    procedure PrepareToRead; // @addr $5B48B4
    function ReadDataFromStream(Stream: TStream): Boolean; // @addr $5B4368
    function ReadDataFromSocket(Socket: TCustomWinSocket): Boolean; // @addr $5B4458
    {$ENDIF}
    function ReadVector(var Value: TAffineVector): Boolean; overload; // @addr $5B3F4C @identity ReadVectorValue
    function ReadPackedVector(var Value: TAffineVector; MinValue, MaxValue: Single): Boolean; overload; // @addr $5B3F58 @identity ReadPackedVectorValue
    function ReadFloat16(MinValue, MaxValue: Single): Single; // @addr $5B4110
    function ReadVector: TAffineVector; overload; // @addr $5B412C @ida "void __usercall $name(TXPackage *Self@<eax>, TAffineVector *Result@<edx>);"
    function ReadPackedVector(MinValue, MaxValue: Single): TAffineVector; overload; // @addr $5B4134 @ida "void __userpurge $name(TXPackage *Self@<eax>, TAffineVector *Result@<edx>, float MaxValue@<^0>, float MinValue@<^4>);"
    function ReadFloat(var Value: Single): Boolean; overload; // @unbound
    function ReadSmallInt(var Value: SmallInt): Boolean; overload; // @unbound
    function ReadWord(var Value: Word): Boolean; overload; // @unbound
    function ReadVector2D(var Value: TAffineVector): Boolean; overload; // @unbound
    function ReadPackedVector2D(var Value: TAffineVector; MinValue, MaxValue: Single): Boolean; overload; // @unbound
    function ReadVector2D: TAffineVector; overload; // @unbound
    function ReadPackedVector2D(MinValue, MaxValue: Single): TAffineVector; overload; // @unbound
    function ReadPackedFloat(const minfloat, maxfloat: Single): Single; overload; // @unbound
  end;

  TXPackageWriter = class(TXPackage) // @size $18
  public
    {$IFDEF LINUX}
    procedure Grow(Count: Integer);
    procedure PrepareToRead;
    function ReadDataFromStream(Stream: TStream): Boolean;
    function ReadDataFromSocket(Socket: TLSocket): Boolean;
    {$ENDIF}
    function BeginWriteBitFields: Boolean; // @addr $5B4568
    function EndWriteBitFields: Boolean; // @addr $5B4574
    function WriteBuffer(const buff; const buffsize: Integer): Boolean; // @addr $5B4620
    function WriteBufferAtCursor(const Buffer; Count, Position: Integer): Boolean; // @addr $5B4594
    function WriteFloat(const value: Single): Boolean; // @addr $5B468C
    function WritePackedFloat(const value, minfloat, maxfloat: Single): Boolean; // @addr $5B46E0
    function WriteBoolean(const value: Boolean): Boolean; // @addr $5B4760
    function WriteInteger(const value: Integer): Boolean; // @addr $5B4774
    function WriteInt24(const value: Integer): Boolean; // @addr $5B4788
    function WriteSmallInt(const value: SmallInt): Boolean; // @addr $5B479C
    function WriteString(const value: AnsiString): Boolean; // @addr $5B47B0
    function WriteShortString(const value: AnsiString): Boolean; // @addr $5B47F4
    function WriteByte(const value: Byte): Boolean; // @addr $5B4838
    function WriteShortInt(Value: ShortInt): Boolean; // @addr $5B484C
    function WriteWord(const value: Word): Boolean; // @addr $5B4860
    function WriteBit(const value: Boolean): Boolean; // @addr $5B4874
    procedure MakePackage(Kind: Integer); // @addr $5B4544
    function WriteVector(const Value: TAffineVector): Boolean; // @addr $5B46A0
    function WritePackage(Source: TXPackage): Boolean; // @addr $5B4948
    procedure Assign(Source: TXPackage); // @addr $5B48D8
    function WritePackedVector(const Value: TAffineVector; MinValue, MaxValue: Single): Boolean; // @addr $5B46AC
    function WriteVector2D(const Value: TAffineVector): Boolean; // @unbound
    function WritePackedVector2D(const Value: TAffineVector; MinValue, MaxValue: Single): Boolean; // @unbound
  end;

{$IFDEF LINUX}
type
  TSendingPackageEvent = procedure(Socket: TLSocket);
var
  gCreateSendingPackageEvent: TSendingPackageEvent = nil;
  gFreeSendingPackageEvent: TSendingPackageEvent = nil;

function GetSendingPackage(Socket: TLSocket): TXPackageWriter;
function CreateSendingPackage(Source: TXPackage): TXPackageWriter;
procedure FreeSendingPackage(Writer: TXPackageWriter);
procedure CleanSendingPackages(Socket: TLSocket); overload;
procedure CleanSendingPackages; overload;
function CountSendingPackages: Integer;
{$ENDIF}

function CreatePackage: TXPackageWriter; // @addr $5B3D08
procedure FreePackage(Writer: TXPackageWriter); // @addr $5B3D2C

implementation

uses OSWPersistentClasses, debug;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

var
  PackageWriters: TPersistentObjectList; // @addr $90435C
  {$IFDEF LINUX}
  SendingPackages: TPersistentObjectList;
  {$ENDIF}

{ @routine $5B3D08 CreatePackage }
function CreatePackage: TXPackageWriter;
begin
  if PackageWriters.Count = 0 then
    Result := TXPackageWriter.Create
  else
    Result := TXPackageWriter(PackageWriters.Pop);
end;
{ @end $5B3D08 }

{ @routine $5B3D2C FreePackage }
procedure FreePackage(Writer: TXPackageWriter);
begin
  if Writer <> nil then
    if PackageWriters.Count < 32 then
      PackageWriters.Push(Writer)
    else
      Writer.Free;
end;
{ @end $5B3D2C }

{$IFDEF LINUX}
function GetSendingPackage(Socket: TLSocket): TXPackageWriter;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to SendingPackages.Count - 1 do
    if TXPackageWriter(SendingPackages.List^[I]).FSendSocket = Socket then
    begin
      Result := TXPackageWriter(SendingPackages.List^[I]);
      Break;
    end;
end;

function CreateSendingPackage(Source: TXPackage): TXPackageWriter;
begin
  Result := TXPackageWriter.Create;
  Result.Assign(Source);
  SendingPackages.Push(Result);
  if Assigned(gCreateSendingPackageEvent) then
    gCreateSendingPackageEvent(Result.FSendSocket);
end;

procedure FreeSendingPackage(Writer: TXPackageWriter);
var
  I: Integer;
begin
  try
    if Writer = nil then Exit;
    for I := 0 to SendingPackages.Count - 1 do
      if SendingPackages.List^[I] = Writer then
      begin
        SendingPackages.Delete(I);
        Break;
      end;
    if Assigned(gFreeSendingPackageEvent) then
      gFreeSendingPackageEvent(Writer.FSendSocket);
    Writer.Free;
  except
  end;
end;

procedure CleanSendingPackages(Socket: TLSocket);
var
  I: Integer;
begin
  try
    if Socket = nil then Exit;
    for I := SendingPackages.Count - 1 downto 0 do
      if TXPackageWriter(SendingPackages.List^[I]).FSendSocket = Socket then
        SendingPackages.DeleteAndFree(I);
  except
  end;
end;

procedure CleanSendingPackages;
begin
  try
    SendingPackages.Clean;
  except
  end;
end;

function CountSendingPackages: Integer;
begin
  Result := SendingPackages.Count;
end;
{$ENDIF}

{ @routine $5B3D50 TXPackage_Create }
constructor TXPackage.Create;
begin
  SetLength(FData, PackageHeaderSize);
  FWritePosition := PackageHeaderSize;
  FReadPosition := 0;
end;
{ @end $5B3D50 }

{ @routine $5B3DA0 TXPackage_Destroy }
destructor TXPackage.Destroy;
begin
  FData := nil;
  inherited Destroy;
end;
{ @end $5B3DA0 }

{ @routine $5B3DD4 TXPackage_GetCapacity }
function TXPackage.GetCapacity: Integer;
begin
  Result := High(FData) + 1 - PackageHeaderSize;
end;
{ @end $5B3DD4 }

{ @routine $5B3DE8 TXPackage_GetCommand }
function TXPackage.GetCommand: Integer;
var
  Header: PPackageHeader;
begin
  Header := PPackageHeader(FData);
  if Header <> nil then Result := Header.Kind else Result := 0;
end;
{ @end $5B3DE8 }

{ @routine $5B3DF8 TXPackage_GetIDFrom }
function TXPackage.GetIDFrom: Integer;
var
  Header: PPackageHeader;
begin
  Header := PPackageHeader(FData);
  if Header <> nil then Result := Header.Sender else Result := 0;
end;
{ @end $5B3DF8 }

{ @routine $5B3E08 TXPackage_SetIDFrom }
procedure TXPackage.SetIDFrom(Value: Integer);
var
  Header: PPackageHeader;
begin
  Header := PPackageHeader(FData);
  if Header <> nil then Header.Sender := Value;
end;
{ @end $5B3E08 }

{ @routine $5B3E14 TXPackage_GetIDTo }
function TXPackage.GetIDTo: Integer;
var
  Header: PPackageHeader;
begin
  Header := PPackageHeader(FData);
  if Header <> nil then Result := Header.Receiver else Result := 0;
end;
{ @end $5B3E14 }

{ @routine $5B3E24 TXPackage_SetIDTo }
procedure TXPackage.SetIDTo(Value: Integer);
var
  Header: PPackageHeader;
begin
  Header := PPackageHeader(FData);
  if Header <> nil then Header.Receiver := Value;
end;
{ @end $5B3E24 }

{ @routine $5B3E30 TXPackage_GetSize }
function TXPackage.GetSize: Integer;
var
  Header: PInteger;
begin
  Header := PInteger(FData);
  if Header <> nil then
    Result := Header^
  else
    Result := 0;
end;
{ @end $5B3E30 }

{ @routine $5B3E40 TXPackage_GetData }
function TXPackage.GetData: PByteVector;
begin
  Result := @FData[PackageHeaderSize];
end;
{ @end $5B3E40 }

{ @routine $5B3E48 TXPackage_GetIsPackage }
function TXPackage.GetIsPackage: Boolean;
begin
  Result := (FWritePosition >= PackageHeaderSize) and (FWritePosition = GetSize + PackageHeaderSize);
end;
{ @end $5B3E48 }

{ @routine $5B3E6C TXPackage_BeginReadBitFields }
function TXPackage.BeginReadBitFields: Boolean;
begin
  FBitMask := 0;
  FBitData := 0;
  Result := True;
end;
{ @end $5B3E6C }

{ @routine $5B3E78 TXPackage_EndReadBitFields }
function TXPackage.EndReadBitFields: Boolean;
begin
  FBitMask := 0;
  FBitData := 0;
  Result := True;
end;
{ @end $5B3E78 }

{ @routine $5B3E84 TXPackage_ReadBuffer }
function TXPackage.ReadBuffer(var buff; const buffsize: Integer): Boolean;
var
  I: Integer;
  Dest: System.PByte;
begin
  Result := False;
  if (buffsize < 0) or (FReadPosition < 0) then Exit;
  if FReadPosition + buffsize > GetSize then Exit;
  Dest := @buff;
  for I := buffsize - 1 downto 0 do
    System.PByte(PtrUInt(Dest) + PtrUInt(I))^ := FData[FReadPosition + PackageHeaderSize + I];
  FReadPosition := FReadPosition + buffsize;
  Result := True;
end;
{ @end $5B3E84 }

{ @routine $5B3ED8 TXPackage_ReadBitValue }
function TXPackage.ReadBit(var Value: Boolean): Boolean; // @identity ReadBitValue
begin
  Result := True;
  if FBitMask < 1 then
  begin
    Result := ReadByte(FBitData);
    if not Result then Exit;
    FBitMask := 1;
  end;
  Value := (FBitData and FBitMask) <> 0;
  FBitMask := FBitMask shl 1;
end;
{ @end $5B3ED8 }

{ @routine $5B3F08 TXPackage_ReadPackedValue }
function TXPackage.ReadPackedFloat(var Value: Single; MinValue, MaxValue: Single): Boolean; // @identity ReadPackedValue
var
  Encoded: Word;
begin
  Result := ReadBuffer(Encoded, SizeOf(Encoded));
  if Result then
    Value := (MaxValue - MinValue) * (Encoded / 65535) + MinValue;
end;
{ @end $5B3F08 }

function TXPackage.ReadVector2D(var Value: TAffineVector): Boolean;
begin
  Value[1] := 0;
  Result := ReadBuffer(Value[0], SizeOf(Single));
  if Result then Result := ReadBuffer(Value[2], SizeOf(Single));
end;

{ @routine $5B3F4C TXPackage_ReadVectorValue }
function TXPackage.ReadVector(var Value: TAffineVector): Boolean; // @identity ReadVectorValue
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;
{ @end $5B3F4C }

function TXPackage.ReadPackedVector2D(var Value: TAffineVector; MinValue, MaxValue: Single): Boolean;
var
  Encoded: array[0..1] of Word;
begin
  Result := ReadBuffer(Encoded, SizeOf(Encoded));
  if Result then
  begin
    Value[0] := Flt16ToFlt32(Encoded[0], MinValue, MaxValue);
    Value[2] := Flt16ToFlt32(Encoded[1], MinValue, MaxValue);
  end;
end;

{ @routine $5B3F58 TXPackage_ReadPackedVectorValue }
function TXPackage.ReadPackedVector(var Value: TAffineVector; MinValue, MaxValue: Single): Boolean; // @identity ReadPackedVectorValue
var
  Encoded: TPackedAffineVector;
begin
  Result := ReadBuffer(Encoded, SizeOf(Encoded));
  if Result then Value := Vec3f16ToVec3f(Encoded, MinValue, MaxValue);
end;
{ @end $5B3F58 }

function TXPackage.ReadFloat(var Value: Single): Boolean;
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;

{ @routine $5B3FA4 TXPackage_ReadIntegerValue }
function TXPackage.ReadInteger(var Value: Integer): Boolean; // @identity ReadIntegerValue
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;
{ @end $5B3FA4 }

{ @routine $5B3FB0 TXPackage_ReadInt24Value }
function TXPackage.ReadInt24(var Value: Integer): Boolean; // @identity ReadInt24Value
begin
  Result := ReadBuffer(Value, 3);
  Value := Value and $FFFFFF;
end;
{ @end $5B3FB0 }

function TXPackage.ReadSmallInt(var Value: SmallInt): Boolean;
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;

{ @routine $5B3FC8 TXPackage_ReadStringValue }
function TXPackage.ReadString(var Value: AnsiString): Boolean; // @identity ReadStringValue
var
  Count: Word;
begin
  Result := ReadBuffer(Count, SizeOf(Count));
  if Result then
  begin
    SetLength(Value, Count);
    if Count > 0 then
      Result := ReadBuffer(Value[1], Count);
  end;
end;
{ @end $5B3FC8 }

{ @routine $5B4014 TXPackage_ReadShortStringValue }
function TXPackage.ReadShortString(var Value: AnsiString): Boolean; // @identity ReadShortStringValue
var
  Count: Byte;
begin
  Result := ReadBuffer(Count, SizeOf(Count));
  if Result then
  begin
    SetLength(Value, Count);
    if Count > 0 then
      Result := ReadBuffer(Value[1], Count);
  end;
end;
{ @end $5B4014 }

{ @routine $5B4060 TXPackage_ReadByteValue }
function TXPackage.ReadByte(var Value: Byte): Boolean; // @identity ReadByteValue
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;
{ @end $5B4060 }

{ @routine $5B406C TXPackage_ReadShortIntValue }
function TXPackage.ReadShortInt(var Value: ShortInt): Boolean; // @identity ReadShortIntValue
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;
{ @end $5B406C }

{ @routine $5B4078 TXPackage_ReadBooleanValue }
function TXPackage.ReadBoolean(var Value: Boolean): Boolean; // @identity ReadBooleanValue
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;
{ @end $5B4078 }

function TXPackage.ReadWord(var Value: Word): Boolean;
begin
  Result := ReadBuffer(Value, SizeOf(Value));
end;

{ @routine $5B4084 TXPackage_SetPosition }
procedure TXPackage.SetPosition(Value: Integer);
begin
  if GetIsPackage and (Value < GetSize) then
    FReadPosition := Value;
end;
{ @end $5B4084 }

{ @routine $5B40A8 TXPackage_ReadBoolean }
function TXPackage.ReadBoolean: Boolean;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B40A8 }

{ @routine $5B40BC TXPackage_ReadByte }
function TXPackage.ReadByte: Byte;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B40BC }

{ @routine $5B40D0 TXPackage_ReadShortInt }
function TXPackage.ReadShortInt: ShortInt;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B40D0 }

{ @routine $5B40E4 TXPackage_ReadBit }
function TXPackage.ReadBit: Boolean;
begin
  ReadBit(Result);
end;
{ @end $5B40E4 }

function TXPackage.ReadPackedFloat(const minfloat, maxfloat: Single): Single;
begin
  ReadPackedFloat(Result, minfloat, maxfloat);
end;

{ @routine $5B40F4 TXPackage_ReadPackedSingle }
function TXPackage.ReadPackedSingle(MinValue, MaxValue: Single): Single;
begin
  ReadPackedFloat(Result, MinValue, MaxValue);
end;
{ @end $5B40F4 }

{ @routine $5B4110 TXPackage_ReadFloat16 }
function TXPackage.ReadFloat16(MinValue, MaxValue: Single): Single;
begin
  ReadPackedFloat(Result, MinValue, MaxValue);
end;
{ @end $5B4110 }

function TXPackage.ReadVector2D: TAffineVector;
begin
  ReadVector2D(Result);
end;

{ @routine $5B412C TXPackage_ReadVector }
function TXPackage.ReadVector: TAffineVector;
begin
  ReadVector(Result);
end;
{ @end $5B412C }

function TXPackage.ReadPackedVector2D(MinValue, MaxValue: Single): TAffineVector;
begin
  ReadPackedVector2D(Result, MinValue, MaxValue);
end;

{ @routine $5B4134 TXPackage_ReadPackedVector }
function TXPackage.ReadPackedVector(MinValue, MaxValue: Single): TAffineVector;
begin
  ReadPackedVector(Result, MinValue, MaxValue);
end;
{ @end $5B4134 }

{ @routine $5B4148 TXPackage_ReadFloat }
function TXPackage.ReadFloat: Single;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B4148 }

{ @routine $5B415C TXPackage_ReadInteger }
function TXPackage.ReadInteger: Integer;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B415C }

{ @routine $5B4170 TXPackage_ReadInt24 }
function TXPackage.ReadInt24: Integer;
begin
  ReadInt24(Result);
end;
{ @end $5B4170 }

{ @routine $5B4180 TXPackage_ReadSmallInt }
function TXPackage.ReadSmallInt: SmallInt;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B4180 }

{ @routine $5B4194 TXPackage_ReadString }
function TXPackage.ReadString: AnsiString;
begin
  ReadString(Result);
end;
{ @end $5B4194 }

{ @routine $5B419C TXPackage_ReadShortString }
function TXPackage.ReadShortString: AnsiString;
begin
  ReadShortString(Result);
end;
{ @end $5B419C }

{ @routine $5B41A4 TXPackage_ReadWord }
function TXPackage.ReadWord: Word;
begin
  ReadBuffer(Result, SizeOf(Result));
end;
{ @end $5B41A4 }

{ @routine $5B41B8 TXPackage_WriteDataToSocket }
function TXPackage.WriteDataToSocket(Sender, Receiver: Integer; Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF}): Boolean;
var
  OriginalReceiver, Written, Remaining, OriginalSender: Integer;
  {$IFNDEF LINUX}
  BlockedRetries: Integer;
  {$ENDIF}
  Header: PPackageHeader;
begin
  Result := False;
  if (Socket = nil) or (not Socket.Connected) then Exit;
  try
    if GetIsPackage then
    begin
      Header := PPackageHeader(FData);
      OriginalSender := Header.Sender;
      OriginalReceiver := Header.Receiver;
      Header.Sender := Sender;
      Header.Receiver := Receiver;
      try
        Remaining := FWritePosition;
        {$IFNDEF LINUX}
        BlockedRetries := 0;
        {$ENDIF}
        repeat
          Written := Socket.{$IFDEF LINUX}Send{$ELSE}SendBuf{$ENDIF}(FData[FWritePosition - Remaining], Remaining);
          if Written > 0 then
          begin
            Remaining := Remaining - Written;
            {$IFNDEF LINUX}
            BlockedRetries := 0;
            {$ENDIF}
          end
          else
          begin
            {$IFNDEF LINUX}
            if not Socket.Connected then Break;
            Inc(BlockedRetries);
            if BlockedRetries >= MaxSendBlockedRetries then
            begin
              {$IFNDEF UTILITY}
              eLog(Format('TXPackage.WriteDataToSocket: stalled peer send aborted after %d retries (%d/%d bytes remaining)',
                [BlockedRetries, Remaining, FWritePosition]));
              {$ENDIF}
              Break;
            end;
            SysUtils.Sleep(1);
            {$ELSE}
            Written := 0;
            {$ENDIF}
          end;
        until (Remaining <= 0) or not Socket.Connected{$IFDEF LINUX} or (Written = 0){$ENDIF};
        {$IFDEF LINUX}
        if (Remaining > Written) and Socket.Connected then
        begin
          FSendRemaining := Remaining;
          FSendSocket := Socket;
          CreateSendingPackage(Self);
        end;
        Result := True;
        {$ELSE}
        Result := (Remaining <= 0);
        {$ENDIF}
      finally
        Header.Sender := OriginalSender;
        Header.Receiver := OriginalReceiver;
      end;
    end;
  except
  end;
end;
{ @end $5B41B8 }

{$IFDEF LINUX}
function TXPackage.ResumeDataToSocket(Socket: TLSocket): Boolean;
var
  Remaining, Written: Integer;
begin
  Result := False;
  Remaining := FSendRemaining;
  try
    try
      if GetIsPackage then
      begin
        repeat
          Written := Socket.Send(FData[FWritePosition - Remaining], Remaining);
          if Written = -1 then Written := 0;
          Dec(Remaining, Written);
        until (Written = 0) or (Remaining <= 0) or not Socket.Connected;
        FSendRemaining := Remaining;
        Result := (Remaining <= 0) or not Socket.Connected;
      end;
    except
    end;
  finally
    FSendRemaining := Remaining;
  end;
end;
{$ENDIF}

{ @routine $5B426C TXPackage_WriteDataToUDPSocket }
function TXPackage.WriteDataToSocket(Sender, Receiver: Integer; Socket: {$IFDEF LINUX}TLSocket; UDP: TLUDP{$ELSE}TIdUDPClient{$ENDIF}): Boolean; // @identity WriteDataToUDPSocket
var
  OriginalReceiver, OriginalSender: Integer;
  Header: PPackageHeader;
begin
  Result := False;
  try
    if GetIsPackage then
    begin
      Header := PPackageHeader(FData);
      OriginalSender := Header.Sender;
      OriginalReceiver := Header.Receiver;
      Header.Sender := Sender;
      Header.Receiver := Receiver;
      {$IFDEF LINUX}
      UDP.Send(FData[0], FWritePosition, Socket);
      {$ELSE}
      Socket.SendBuffer(FData[0], FWritePosition);
      {$ENDIF}
      Header.Sender := OriginalSender;
      Header.Receiver := OriginalReceiver;
      Result := True;
    end
    else Result := False;
  except
  end;
end;
{ @end $5B426C }

{ @routine $5B42F4 TXPackage_WriteDataToStream }
function TXPackage.WriteDataToStream(Stream: TStream): Boolean;
begin
  Result := True;
  if GetSize > 0 then
    Result := GetSize = Stream.Write(FData[0], GetSize + PackageHeaderSize);
end;
{ @end $5B42F4 }

{ @routine $5B4334 TXPackage_Grow }
procedure {$IFDEF LINUX}TXPackageWriter{$ELSE}TXPackage{$ENDIF}.Grow(Count: Integer);
var
  NewCapacity: Integer;
begin
  if (Count < 0) or (Count > MaxPackageSize) then
    raise EXPackageRead.CreateFmt('TXPackage.Grow: invalid packet size %d (max %d)', [Count, MaxPackageSize]);
  if Count > GetCapacity then
  begin
    if Count > (MaxPackageSize div 2) then
      NewCapacity := MaxPackageSize
    else
      NewCapacity := Count * 2;
    SetLength(FData, NewCapacity + PackageHeaderSize);
  end;
end;
{ @end $5B4334 }

{ @routine $5B4368 TXPackage_ReadDataFromStream }
function {$IFDEF LINUX}TXPackageWriter{$ELSE}TXPackage{$ENDIF}.ReadDataFromStream(Stream: TStream): Boolean;
var
  Count: Integer;
begin
  Result := False;
  try
    if GetIsPackage then PrepareToRead;
    if FWritePosition < PackageHeaderSize then
    begin
      Count := Stream.Read(FData[FWritePosition], PackageHeaderSize - FWritePosition);
      if Count > 0 then FWritePosition := FWritePosition + Count;
      if FWritePosition = PackageHeaderSize then
      begin
        FReadPosition := 0;
        if (GetSize < 0) or (GetSize > MaxPackageSize) then
        begin
          {$IFNDEF UTILITY}
          eLog(Format('TXPackage.ReadDataFromStream: rejected malformed packet size %d', [GetSize]));
          {$ENDIF}
          PrepareToRead;
          Exit;
        end;
        Grow(GetSize);
      end;
    end;
    if FWritePosition >= PackageHeaderSize then
    begin
      debug.Assert(GetSize >= FWritePosition - PackageHeaderSize, '');
      Count := Stream.Read(FData[FWritePosition], GetSize + PackageHeaderSize - FWritePosition);
      if Count > 0 then FWritePosition := FWritePosition + Count;
    end;
    Result := GetIsPackage;
  except
  end;
end;
{ @end $5B4368 }

{ @routine $5B4458 TXPackage_ReadDataFromSocket }
function {$IFDEF LINUX}TXPackageWriter{$ELSE}TXPackage{$ENDIF}.ReadDataFromSocket(Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF}): Boolean;
var
  Count: Integer;
begin
  Result := False;
  try
    if GetIsPackage then PrepareToRead;
    if FWritePosition < PackageHeaderSize then
    begin
      {$IFDEF LINUX}
      if PackageHeaderSize - FWritePosition > 0 then
        Count := Socket.Get(FData[FWritePosition], PackageHeaderSize - FWritePosition)
      else
        Count := 0;
      {$ELSE}
      Count := Socket.ReceiveBuf(FData[FWritePosition], PackageHeaderSize - FWritePosition);
      {$ENDIF}
      if Count > 0 then Inc(FWritePosition, Count);
      if FWritePosition = PackageHeaderSize then
      begin
        FReadPosition := 0;
        if (GetSize < 0) or (GetSize > MaxPackageSize) then
        begin
          {$IFNDEF UTILITY}
          eLog(Format('TXPackage.ReadDataFromSocket: rejected malformed packet size %d', [GetSize]));
          {$ENDIF}
          PrepareToRead;
          Exit;
        end;
        Grow(GetSize);
      end;
    end;
    if FWritePosition >= PackageHeaderSize then
    begin
      debug.Assert(GetSize >= FWritePosition - PackageHeaderSize, '');
      {$IFDEF LINUX}
      if GetSize + PackageHeaderSize - FWritePosition > 0 then
        Count := Socket.Get(FData[FWritePosition], GetSize + PackageHeaderSize - FWritePosition)
      else
        Count := 0;
      {$ELSE}
      Count := Socket.ReceiveBuf(FData[FWritePosition], GetSize + PackageHeaderSize - FWritePosition);
      {$ENDIF}
      if Count > 0 then Inc(FWritePosition, Count);
    end;
    Result := GetIsPackage;
  except
  end;
end;
{ @end $5B4458 }

{ @routine $5B4544 TXPackageWriter_MakePackage }
procedure TXPackageWriter.MakePackage(Kind: Integer);
var
  Header: PPackageHeader;
begin
  Header := PPackageHeader(FData);
  Header.Size := 0;
  Header.Kind := Word(Kind);
  Header.Sender := 0;
  Header.Receiver := 0;
  FWritePosition := PackageHeaderSize;
  FReadPosition := 0;
end;
{ @end $5B4544 }

{ @routine $5B4568 TXPackageWriter_BeginWriteBitFields }
function TXPackageWriter.BeginWriteBitFields: Boolean;
begin
  FBitData := 0;
  FBitMask := 0;
  Result := True;
end;
{ @end $5B4568 }

{ @routine $5B4574 TXPackageWriter_EndWriteBitFields }
function TXPackageWriter.EndWriteBitFields: Boolean;
begin
  Result := True;
  if FBitMask <> 0 then
  begin
    Result := WriteByte(FBitData);
    FBitData := 0;
    FBitMask := 0;
  end;
end;
{ @end $5B4574 }

{ @routine $5B4594 TXPackageWriter_WriteBufferAtCursor }
function TXPackageWriter.WriteBufferAtCursor(const Buffer; Count, Position: Integer): Boolean;
var
  Index: Integer;
  Source: Pointer;
begin
  if not GetIsPackage then
  begin
    Result := False;
    Exit;
  end;
  if Position > FWritePosition then
  begin
    Result := False;
    Exit;
  end;
  if Position + Count > GetCapacity then Grow(Position + Count);
  Source := @Buffer;
  for Index := Count - 1 downto 0 do
    FData[Position + Index] := System.PByte(PtrUInt(Source) + PtrUInt(Index))^;
  Position := Position + Count;
  with PPackageHeader(FData)^ do
  if Position - PackageHeaderSize > Size then
  begin
    Size := Position - PackageHeaderSize;
    FWritePosition := Position;
  end;
  Result := True;
end;
{ @end $5B4594 }

{ @routine $5B4620 TXPackageWriter_WriteBuffer }
function TXPackageWriter.WriteBuffer(const buff; const buffsize: Integer): Boolean;
var
  Source: System.PByte;
  I: Integer;
begin
  if not GetIsPackage then
  begin
    Result := False;
    Exit;
  end;
  if FWritePosition + buffsize > GetCapacity then
    Grow(FWritePosition + buffsize);
  Source := @buff;
  for I := buffsize - 1 downto 0 do
    FData[FWritePosition + I] := System.PByte(PtrUInt(Source) + PtrUInt(I))^;
  Inc(FWritePosition, buffsize);
  with PPackageHeader(FData)^ do Size := FWritePosition - PackageHeaderSize;
  Result := True;
end;
{ @end $5B4620 }

{ @routine $5B468C TXPackageWriter_WriteFloat }
function TXPackageWriter.WriteFloat(const value: Single): Boolean;
begin
  Result := WriteBuffer(value, SizeOf(value));
end;
{ @end $5B468C }

function TXPackageWriter.WriteVector2D(const Value: TAffineVector): Boolean;
begin
  Result := WriteBuffer(Value[0], SizeOf(Single));
  if Result then Result := WriteBuffer(Value[2], SizeOf(Single));
end;

{ @routine $5B46A0 TXPackageWriter_WriteVector }
function TXPackageWriter.WriteVector(const Value: TAffineVector): Boolean;
begin
  Result := WriteBuffer(Value, SizeOf(Value));
end;
{ @end $5B46A0 }

function TXPackageWriter.WritePackedVector2D(const Value: TAffineVector; MinValue, MaxValue: Single): Boolean;
var
  Encoded: array[0..1] of Word;
begin
  Encoded[0] := Flt32ToFlt16(Value[0], MinValue, MaxValue);
  Encoded[1] := Flt32ToFlt16(Value[2], MinValue, MaxValue);
  Result := WriteBuffer(Encoded, SizeOf(Encoded));
end;

{ @routine $5B46AC TXPackageWriter_WritePackedVector }
function TXPackageWriter.WritePackedVector(const Value: TAffineVector; MinValue, MaxValue: Single): Boolean;
var
  Encoded: TPackedAffineVector;
begin
  Encoded := Vec3fToVec3f16(Value, MinValue, MaxValue);
  Result := WriteBuffer(Encoded, SizeOf(Encoded));
end;
{ @end $5B46AC }

{ @routine $5B46E0 TXPackageWriter_WritePackedFloat }
function TXPackageWriter.WritePackedFloat(const value, minfloat, maxfloat: Single): Boolean;
var
  Fraction: Single;
  Encoded: Word;
begin
  Fraction := (value - minfloat) / (maxfloat - minfloat);
  if Fraction > 1 then
    Fraction := 1
  else if Fraction < 0 then
    Fraction := 0;
  Encoded := OSWGeometry.Round(Fraction * 65535);
  Result := WriteBuffer(Encoded, SizeOf(Encoded));
end;
{ @end $5B46E0 }

{ @routine $5B4760 TXPackageWriter_WriteBoolean }
function TXPackageWriter.WriteBoolean(const value: Boolean): Boolean;
begin
  Result := WriteBuffer(value, SizeOf(value));
end;
{ @end $5B4760 }

{ @routine $5B4774 TXPackageWriter_WriteInteger }
function TXPackageWriter.WriteInteger(const value: Integer): Boolean;
begin
  Result := WriteBuffer(value, SizeOf(value));
end;
{ @end $5B4774 }

{ @routine $5B4788 TXPackageWriter_WriteInt24 }
function TXPackageWriter.WriteInt24(const value: Integer): Boolean;
begin
  Result := WriteBuffer(value, 3);
end;
{ @end $5B4788 }

{ @routine $5B479C TXPackageWriter_WriteSmallInt }
function TXPackageWriter.WriteSmallInt(const value: SmallInt): Boolean;
begin
  Result := WriteBuffer(value, SizeOf(value));
end;
{ @end $5B479C }

{ @routine $5B47B0 TXPackageWriter_WriteString }
function TXPackageWriter.WriteString(const value: AnsiString): Boolean;
var
  Count: Integer;
begin
  Count := Length(value);
  if Count > High(Word) then Count := High(Word);
  Result := WriteWord(Count);
  if Result and (Count > 0) then
    Result := WriteBuffer(value[1], Count);
end;
{ @end $5B47B0 }

{ @routine $5B47F4 TXPackageWriter_WriteShortString }
function TXPackageWriter.WriteShortString(const value: AnsiString): Boolean;
var
  Count: Integer;
begin
  Count := Length(value);
  if Count > High(Byte) then Count := High(Byte);
  Result := WriteByte(Count);
  if Result and (Count > 0) then
    Result := WriteBuffer(value[1], Count);
end;
{ @end $5B47F4 }

{ @routine $5B4838 TXPackageWriter_WriteByte }
function TXPackageWriter.WriteByte(const value: Byte): Boolean;
begin
  Result := WriteBuffer(value, SizeOf(value));
end;
{ @end $5B4838 }

{ @routine $5B484C TXPackageWriter_WriteShortInt }
function TXPackageWriter.WriteShortInt(Value: ShortInt): Boolean;
begin
  Result := WriteBuffer(Value, SizeOf(Value));
end;
{ @end $5B484C }

{ @routine $5B4860 TXPackageWriter_WriteWord }
function TXPackageWriter.WriteWord(const value: Word): Boolean;
begin
  Result := WriteBuffer(value, SizeOf(value));
end;
{ @end $5B4860 }

{ @routine $5B4874 TXPackageWriter_WriteBit }
function TXPackageWriter.WriteBit(const value: Boolean): Boolean;
begin
  Result := True;
  if FBitMask = 0 then FBitMask := 1;
  if value then
    FBitData := FBitData or FBitMask
  else
    FBitData := FBitData and not FBitMask;
  FBitMask := FBitMask shl 1;
  if FBitMask = 0 then
  begin
    Result := WriteByte(FBitData);
    FBitData := 0;
    FBitMask := 0;
  end;
end;
{ @end $5B4874 }

{ @routine $5B48B4 TXPackage_PrepareToRead }
procedure {$IFDEF LINUX}TXPackageWriter{$ELSE}TXPackage{$ENDIF}.PrepareToRead;
begin
  with PPackageHeader(FData)^ do
  begin
    Size := 0;
    Kind := 0;
    Sender := 0;
    Receiver := 0;
  end;
  FWritePosition := 0;
  FReadPosition := -1;
end;
{ @end $5B48B4 }

{ @routine $5B48D8 TXPackageWriter_Assign }
procedure TXPackageWriter.Assign(Source: TXPackage);
begin
  if Source = Self then Exit;
  if Source = nil then
  begin
    MakePackage(0);
    Exit;
  end;
  if High(FData) < Source.FWritePosition then
  begin
    FData := nil;
    if Source.FWritePosition > PackageHeaderSize then
      Grow(Source.FWritePosition - PackageHeaderSize)
    else
      SetLength(FData, PackageHeaderSize);
  end;
  Move(Source.FData[0], FData[0], Source.FWritePosition);
  FWritePosition := Source.FWritePosition;
  FReadPosition := Source.FReadPosition;
  FRecordedTime := Source.FRecordedTime;
  FBitData := Source.FBitData;
  FBitMask := Source.FBitMask;
  {$IFDEF LINUX}
  FSendRemaining := Source.FSendRemaining;
  FSendSocket := Source.FSendSocket;
  {$ENDIF}
end;
{ @end $5B48D8 }

{ @routine $5B4948 TXPackageWriter_WritePackage }
function TXPackageWriter.WritePackage(Source: TXPackage): Boolean;
begin
  Result := WriteBuffer(Source.GetData^, Source.GetSize);
end;
{ @end $5B4948 }

// @unit-initialization $5B49A8
// @unit-finalization $5B496C
initialization
  PackageWriters := TPersistentObjectList.Create;
  PackageWriters.ReleaseStorageOnClear := False;
  {$IFDEF LINUX}
  SendingPackages := TPersistentObjectList.Create;
  SendingPackages.ReleaseStorageOnClear := False;
  {$ENDIF}
finalization
  PackageWriters.CleanFree;
  {$IFDEF LINUX}
  SendingPackages.CleanFree;
  {$ENDIF}
end.
