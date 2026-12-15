unit XDesyncInspector;

{===============================================================================
  Cossacks 3 Engine Extension: Multiplayer & Replay Desync Inspector
  File: src/engine_ext/XDesyncInspector.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Design Highlights:
    1. Fast deterministic dual incremental state hasher (TStateHasher):
       - FNV-1a 64-bit (offset $CBF29CE484222325, prime $00000100000001B3)
       - IEEE 802.3 CRC32 (table-driven 256-entry LUT, poly $EDB88320)
       - Deterministic little-endian encoding for integers, booleans, fixed-point
         values, length-prefixed strings, raw byte buffers, and IEEE-754 floats
         with strict -0.0 -> +0.0 normalization and quiet-NaN canonicalization.
    2. Per-tick hierarchical subsystem checksums (TTickChecksum):
       - Tick, RngHash, UnitsHash, ResourcesHash, BuildingsHash, OrdersHash,
         CombinedHash (+ complementary per-subsystem CRC32 digests).
       - Stored in an O(1) lockstep ring buffer (TDesyncRingBuffer, default
         capacity 4096 ticks) with wraparound tracking and sparse/dense lookup.
    3. Remote-vs-local comparison (ComparePeerTick / ComparePeerTicks):
       - Pinpoints the exact earliest divergent tick across out-of-order peer
         reports and attributes the exact divergent subsystem(s).
       - Exports structured human-readable text and RFC 8259 JSON desync reports
         (ExportDesyncReport / ExportDesyncReportToFile) with preceding tick
         history context, plus compact 96-byte wire serialization for XLanManager.
    4. Built-in self-test suite (RunDesyncInspectorSelfTest) verifying IETF/IEEE
       known-answer vectors, incremental determinism, -0.0 & NaN normalization,
       ring-buffer wraparound (small + 4096), exact OOS subsystem attribution,
       wire round-trip, and text/JSON report export.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  SysUtils, Classes;

const
  cDesyncInspectorVersion     = '1.0.0';
  cDefaultDesyncRingCapacity  = 4096;
  cDesyncWireMagic            = $53443343; { 'C3DS' little-endian }
  cDesyncWireVersion          = 1;
  cDesyncWirePacketSize       = 96;

  { Subsystem populated bitmask flags in TTickChecksum.PopulatedMask }
  cSubsystemBitRng            = $01;
  cSubsystemBitUnits          = $02;
  cSubsystemBitResources      = $04;
  cSubsystemBitBuildings      = $08;
  cSubsystemBitOrders         = $10;
  cSubsystemBitAll            = $1F;

  { Standard FNV-1a 64-bit parameters }
  {$IFDEF FPC}
  cFNV1a64OffsetBasis: UInt64 = QWord($CBF29CE484222325);
  cFNV1a64Prime: UInt64       = QWord($00000100000001B3);
  {$ELSE}
  { Exact 64-bit two's-complement bit pattern of $CBF29CE484222325 }
  cFNV1a64OffsetBasis: Int64  = -3750763034362895579;
  cFNV1a64Prime: Int64        = $00000100000001B3;
  {$ENDIF}

  {$IFDEF FPC}
    {$IFDEF CPUX86_64}
  cDesyncDefaultEngineBuild   = 'Cossacks3-Win64-FPC';
    {$ELSE}
  cDesyncDefaultEngineBuild   = 'Cossacks3-Win32-FPC';
    {$ENDIF}
  {$ELSE}
  cDesyncDefaultEngineBuild   = 'Cossacks3-Win32-Delphi7';
  {$ENDIF}

type
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(UInt64)}
  UInt64 = Int64;
      {$IFEND}
    {$ELSE}
  UInt64 = Int64;
    {$ENDIF}
  {$ENDIF}

  { Bit-exact 2x32-bit overlay for portable 64-bit manipulation on D7 & FPC }
  TDesyncUInt64Rec = packed record
    Lo: LongWord;
    Hi: LongWord;
  end;

  { Dual digest emitted by TStateHasher }
  TStateDigest = record
    FNV64: UInt64;
    CRC32: LongWord;
    ByteCount: UInt64;
  end;

  { Hierarchical lockstep subsystems }
  TDesyncSubsystem = (
    dsRng,
    dsUnits,
    dsResources,
    dsBuildings,
    dsOrders,
    dsCombined
  );
  TDesyncSubsystems = set of TDesyncSubsystem;

  { Per-tick hierarchical subsystem checksum }
  TTickChecksum = record
    Tick: Int64;
    SimTimeMs: Int64;
    RngHash: UInt64;
    UnitsHash: UInt64;
    ResourcesHash: UInt64;
    BuildingsHash: UInt64;
    OrdersHash: UInt64;
    CombinedHash: UInt64;
    RngCRC32: LongWord;
    UnitsCRC32: LongWord;
    ResourcesCRC32: LongWord;
    BuildingsCRC32: LongWord;
    OrdersCRC32: LongWord;
    CombinedCRC32: LongWord;
    PopulatedMask: Byte;
    Valid: Boolean;
  end;
  PTickChecksum = ^TTickChecksum;
  TTickChecksumArray = array of TTickChecksum;

  { Compact 96-byte fixed wire representation for LAN / replay packets }
  TTickChecksumWireBytes = array[0..cDesyncWirePacketSize - 1] of Byte;

  TDesyncCompareStatus = (
    dcsMatch,
    dcsDesynced,
    dcsTickNotFound,
    dcsTickInFuture
  );

  TDesyncComparisonResult = record
    Status: TDesyncCompareStatus;
    PeerId: Integer;
    PeerName: string;
    Tick: Int64;
    DivergentSubsystems: TDesyncSubsystems;
    IsFirstDivergence: Boolean;
    FirstDivergentTick: Int64;
    FirstDivergentSubsystems: TDesyncSubsystems;
    LocalChecksum: TTickChecksum;
    RemoteChecksum: TTickChecksum;
  end;

  TDesyncSessionMetadata = record
    SessionId: string;
    MapName: string;
    GameMode: string;
    LocalPeerId: Integer;
    LocalPeerName: string;
    EngineBuild: string;
    ScriptChecksum: string;
    InitialRandomSeed: LongInt;
  end;

  TDesyncReportFormat = (
    drfText,
    drfJSON
  );

  TDesyncEventRecord = record
    HasDesync: Boolean;
    PeerId: Integer;
    PeerName: string;
    FirstDivergentTick: Int64;
    DivergentSubsystems: TDesyncSubsystems;
    LocalChecksum: TTickChecksum;
    RemoteChecksum: TTickChecksum;
    HasLastMatchingTick: Boolean;
    LastMatchingTick: Int64;
    LastMatchingChecksum: TTickChecksum;
    TotalComparisons: Int64;
    TotalMatches: Int64;
    TotalMismatches: Int64;
  end;

  { Fast deterministic incremental FNV-1a 64-bit + IEEE 802.3 CRC32 hasher }
  TStateHasher = class(TObject)
  private
    FFNV64: UInt64;
    FCRC32: LongWord;
    FByteCount: UInt64;
  public
    constructor Create;
    procedure Reset;

    { Raw byte buffers }
    procedure AddBytes(const Data; Size: Integer);
    procedure AddBuffer(Data: Pointer; Size: Integer);

    { Deterministic integer & boolean primitives (little-endian) }
    procedure AddByte(Value: Byte);
    procedure AddShortInt(Value: ShortInt);
    procedure AddBoolean(Value: Boolean);
    procedure AddWord(Value: Word);
    procedure AddSmallInt(Value: SmallInt);
    procedure AddInt32(Value: LongInt);
    procedure AddUInt32(Value: LongWord);
    procedure AddInteger(Value: Integer);
    procedure AddCardinal(Value: Cardinal);
    procedure AddInt64(Value: Int64);
    procedure AddUInt64(Value: UInt64);

    { IEEE-754 floats (-0.0 -> +0.0 normalization + NaN canonicalization) }
    procedure AddSingle(Value: Single);
    procedure AddDouble(Value: Double);
    procedure AddVec2F(X, Y: Single);
    procedure AddVec3F(X, Y, Z: Single);

    { Fixed-point quantized float helpers (rounding-mode independent) }
    procedure AddFixedPoint(Value: Double; PrecisionScale: Int64 = 1000);
    procedure AddQuantizedSingle(Value: Single; PrecisionScale: LongInt = 1000);

    { Length-prefixed strings (prevents boundary concatenation collisions) }
    procedure AddAnsiString(const Value: AnsiString);
    procedure AddString(const Value: string);

    { Hierarchical digest composition }
    procedure AddDigest(const Value: TStateDigest);

    { Non-destructive digest accessors }
    function GetFNV64: UInt64;
    function GetCRC32: LongWord;
    function GetByteCount: UInt64;
    function GetDigest: TStateDigest;
    procedure Finalize(out Digest: TStateDigest);

    property FNV64: UInt64 read GetFNV64;
    property CRC32: LongWord read GetCRC32;
    property ByteCount: UInt64 read GetByteCount;
  end;

  { Lockstep ring buffer storing per-tick checksums (default 4096 ticks) }
  TDesyncRingBuffer = class(TObject)
  private
    FEntries: array of TTickChecksum;
    FCapacity: Integer;
    FMask: Integer;
    FIsPowerOfTwo: Boolean;
    FWriteIndex: Integer;
    FCount: Integer;
    FTotalPushed: Int64;
    FOldestTick: Int64;
    FLatestTick: Int64;
    function WrapIndex(Index: Integer): Integer;
    function GetHasWrapped: Boolean;
  public
    constructor Create(ACapacity: Integer = cDefaultDesyncRingCapacity);
    destructor Destroy; override;

    procedure Clear;
    procedure Push(const Entry: TTickChecksum);

    function TryGetByTick(Tick: Int64; out Entry: TTickChecksum): Boolean;
    function GetAtAge(AgeFromNewest: Integer; out Entry: TTickChecksum): Boolean;
    function GetOldest(out Entry: TTickChecksum): Boolean;
    function GetLatest(out Entry: TTickChecksum): Boolean;
    function GetAllEntries: TTickChecksumArray;
    function GetEntriesUpToTick(TargetTick: Int64; MaxCount: Integer): TTickChecksumArray;

    property Capacity: Integer read FCapacity;
    property Count: Integer read FCount;
    property TotalPushed: Int64 read FTotalPushed;
    property HasWrapped: Boolean read GetHasWrapped;
    property OldestTick: Int64 read FOldestTick;
    property LatestTick: Int64 read FLatestTick;
  end;

  { High-level Multiplayer & Replay Desync Inspector }
  TDesyncInspector = class(TObject)
  private
    FRingBuffer: TDesyncRingBuffer;
    FMetadata: TDesyncSessionMetadata;
    FFirstEvent: TDesyncEventRecord;
    FRngHasher: TStateHasher;
    FUnitsHasher: TStateHasher;
    FResourcesHasher: TStateHasher;
    FBuildingsHasher: TStateHasher;
    FOrdersHasher: TStateHasher;
    FCombineHasher: TStateHasher;
    FCurrentTick: Int64;
    FCurrentSimTimeMs: Int64;
    FCurrentPopulatedMask: Byte;
    FTickActive: Boolean;
    FLastMatchingTick: Int64;
    FHasLastMatchingTick: Boolean;
    FLastMatchingChecksum: TTickChecksum;
    function GetHasDesync: Boolean;
    function GetFirstDivergentTick: Int64;
    function GetFirstDivergentSubsystems: TDesyncSubsystems;
  public
    constructor Create(ARingCapacity: Integer = cDefaultDesyncRingCapacity);
    destructor Destroy; override;

    procedure Reset;
    procedure SetSessionMetadata(const Metadata: TDesyncSessionMetadata);

    { Per-tick incremental capture API (zero per-tick heap allocations) }
    procedure BeginTick(Tick: Int64; SimTimeMs: Int64 = 0);
    function SubsystemHasher(Subsystem: TDesyncSubsystem): TStateHasher;

    { Domain-oriented convenience feeders (aligned with Cossacks 3 state) }
    procedure HashRngSeed(Seed: LongInt; StreamId: LongInt = 0);
    procedure HashUnitState(UnitId: LongInt; OwnerPlayerId: Integer;
      PosX, PosY, PosZ: Single; Health: Single; StateTag: LongInt);
    procedure HashPlayerResources(PlayerId: Integer;
      Food, Wood, Stone, Gold, Iron, Coal: Int64);
    procedure HashBuildingState(BuildingId: LongInt; OwnerPlayerId: Integer;
      PosX, PosZ: Single; Health: Single; BuildProgress: Single;
      QueueCount: Integer);
    procedure HashOrderAction(ActionTag: Byte; PlayerId: Integer;
      SubjectId: LongInt; TargetX, TargetZ: Single; Param1: LongInt = 0);

    function EndTick: TTickChecksum;
    procedure RecordTickChecksum(const Checksum: TTickChecksum);

    { Local vs remote comparison }
    function ComparePeerTick(PeerId: Integer; const PeerName: string;
      const RemoteChecksum: TTickChecksum): TDesyncComparisonResult;
    function ComparePeerTicks(PeerId: Integer; const PeerName: string;
      const RemoteChecksums: array of TTickChecksum): TDesyncComparisonResult;

    { Structured report export }
    function ExportDesyncReport(Format: TDesyncReportFormat;
      ContextTicksBefore: Integer = 5): string;
    function ExportDesyncReportToFile(const FilePath: string;
      Format: TDesyncReportFormat; ContextTicksBefore: Integer = 5): Boolean;

    property RingBuffer: TDesyncRingBuffer read FRingBuffer;
    property Metadata: TDesyncSessionMetadata read FMetadata;
    property FirstDesyncEvent: TDesyncEventRecord read FFirstEvent;
    property HasDesync: Boolean read GetHasDesync;
    property FirstDivergentTick: Int64 read GetFirstDivergentTick;
    property FirstDivergentSubsystems: TDesyncSubsystems read GetFirstDivergentSubsystems;
    property RngHasher: TStateHasher read FRngHasher;
    property UnitsHasher: TStateHasher read FUnitsHasher;
    property ResourcesHasher: TStateHasher read FResourcesHasher;
    property BuildingsHasher: TStateHasher read FBuildingsHasher;
    property OrdersHasher: TStateHasher read FOrdersHasher;
  end;

{ Standalone IEEE-754 normalization & digest helpers }
function NormalizeSingleBits(Value: Single): LongWord;
procedure NormalizeDoubleBits(Value: Double; out LoBits, HiBits: LongWord);
function ComputeFNV1a64(const Data; Size: Integer): UInt64;
function ComputeCRC32(const Data; Size: Integer): LongWord;
function ComputeStateDigest(const Data; Size: Integer): TStateDigest;
function DigestEqual(const A, B: TStateDigest): Boolean;

{ Hex & formatting helpers }
function Hash64ToHex(Value: UInt64): string;
function CRC32ToHex(Value: LongWord): string;
function DigestToHex(const Digest: TStateDigest): string;
function DesyncSubsystemName(Subsystem: TDesyncSubsystem): string;
function DesyncSubsystemsToString(Subsystems: TDesyncSubsystems): string;
function DesyncCompareStatusToString(Status: TDesyncCompareStatus): string;

{ Tick checksum initialization, finalization, comparison, and wire encoding }
procedure InitTickChecksum(out Checksum: TTickChecksum; Tick: Int64 = -1;
  SimTimeMs: Int64 = 0);
procedure FinalizeTickChecksum(var Checksum: TTickChecksum);
function CompareTickChecksums(const LocalChecksum, RemoteChecksum: TTickChecksum;
  out DivergentSubsystems: TDesyncSubsystems): Boolean;
function SerializeTickChecksum(const Checksum: TTickChecksum;
  out WireBytes: TTickChecksumWireBytes): Integer;
function DeserializeTickChecksum(const Buffer; Size: Integer;
  out Checksum: TTickChecksum): Boolean;

{ Session metadata, event initialization, and standalone report formatters }
function DefaultDesyncSessionMetadata: TDesyncSessionMetadata;
procedure InitDesyncEventRecord(out Event: TDesyncEventRecord);
procedure InitComparisonResult(out Res: TDesyncComparisonResult);
function FormatDesyncReportText(const Metadata: TDesyncSessionMetadata;
  const Event: TDesyncEventRecord;
  const ContextHistory: TTickChecksumArray): string;
function FormatDesyncReportJSON(const Metadata: TDesyncSessionMetadata;
  const Event: TDesyncEventRecord;
  const ContextHistory: TTickChecksumArray): string;

{ Built-in verification suite }
function RunDesyncInspectorSelfTest(out SummaryReport: string): Boolean;

implementation

const
  cHexDigits: array[0..15] of AnsiChar = (
    '0', '1', '2', '3', '4', '5', '6', '7',
    '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'
  );

  { Standard IEEE 802.3 CRC-32 lookup table (reflected polynomial $EDB88320) }
  cCRC32Table: array[0..255] of LongWord = (
    $00000000, $77073096, $EE0E612C, $990951BA, $076DC419, $706AF48F, $E963A535, $9E6495A3,
    $0EDB8832, $79DCB8A4, $E0D5E91E, $97D2D988, $09B64C2B, $7EB17CBD, $E7B82D07, $90BF1D91,
    $1DB71064, $6AB020F2, $F3B97148, $84BE41DE, $1ADAD47D, $6DDDE4EB, $F4D4B551, $83D385C7,
    $136C9856, $646BA8C0, $FD62F97A, $8A65C9EC, $14015C4F, $63066CD9, $FA0F3D63, $8D080DF5,
    $3B6E20C8, $4C69105E, $D56041E4, $A2677172, $3C03E4D1, $4B04D447, $D20D85FD, $A50AB56B,
    $35B5A8FA, $42B2986C, $DBBBC9D6, $ACBCF940, $32D86CE3, $45DF5C75, $DCD60DCF, $ABD13D59,
    $26D930AC, $51DE003A, $C8D75180, $BFD06116, $21B4F4B5, $56B3C423, $CFBA9599, $B8BDA50F,
    $2802B89E, $5F058808, $C60CD9B2, $B10BE924, $2F6F7C87, $58684C11, $C1611DAB, $B6662D3D,
    $76DC4190, $01DB7106, $98D220BC, $EFD5102A, $71B18589, $06B6B51F, $9FBFE4A5, $E8B8D433,
    $7807C9A2, $0F00F934, $9609A88E, $E10E9818, $7F6A0DBB, $086D3D2D, $91646C97, $E6635C01,
    $6B6B51F4, $1C6C6162, $856530D8, $F262004E, $6C0695ED, $1B01A57B, $8208F4C1, $F50FC457,
    $65B0D9C6, $12B7E950, $8BBEB8EA, $FCB9887C, $62DD1DDF, $15DA2D49, $8CD37CF3, $FBD44C65,
    $4DB26158, $3AB551CE, $A3BC0074, $D4BB30E2, $4ADFA541, $3DD895D7, $A4D1C46D, $D3D6F4FB,
    $4369E96A, $346ED9FC, $AD678846, $DA60B8D0, $44042D73, $33031DE5, $AA0A4C5F, $DD0D7CC9,
    $5005713C, $270241AA, $BE0B1010, $C90C2086, $5768B525, $206F85B3, $B966D409, $CE61E49F,
    $5EDEF90E, $29D9C998, $B0D09822, $C7D7A8B4, $59B33D17, $2EB40D81, $B7BD5C3B, $C0BA6CAD,
    $EDB88320, $9ABFB3B6, $03B6E20C, $74B1D29A, $EAD54739, $9DD277AF, $04DB2615, $73DC1683,
    $E3630B12, $94643B84, $0D6D6A3E, $7A6A5AA8, $E40ECF0B, $9309FF9D, $0A00AE27, $7D079EB1,
    $F00F9344, $8708A3D2, $1E01F268, $6906C2FE, $F762575D, $806567CB, $196C3671, $6E6B06E7,
    $FED41B76, $89D32BE0, $10DA7A5A, $67DD4ACC, $F9B9DF6F, $8EBEEFF9, $17B7BE43, $60B08ED5,
    $D6D6A3E8, $A1D1937E, $38D8C2C4, $4FDFF252, $D1BB67F1, $A6BC5767, $3FB506DD, $48B2364B,
    $D80D2BDA, $AF0A1B4C, $36034AF6, $41047A60, $DF60EFC3, $A867DF55, $316E8EEF, $4669BE79,
    $CB61B38C, $BC66831A, $256FD2A0, $5268E236, $CC0C7795, $BB0B4703, $220216B9, $5505262F,
    $C5BA3BBE, $B2BD0B28, $2BB45A92, $5CB36A04, $C2D7FFA7, $B5D0CF31, $2CD99E8B, $5BDEAE1D,
    $9B64C2B0, $EC63F226, $756AA39C, $026D930A, $9C0906A9, $EB0E363F, $72076785, $05005713,
    $95BF4A82, $E2B87A14, $7BB12BAE, $0CB61B38, $92D28E9B, $E5D5BE0D, $7CDCEFB7, $0BDBDF21,
    $86D3D2D4, $F1D4E242, $68DDB3F8, $1FDA836E, $81BE16CD, $F6B9265B, $6FB077E1, $18B74777,
    $88085AE6, $FF0F6A70, $66063BCA, $11010B5C, $8F659EFF, $F862AE69, $616BFFD3, $166CCF45,
    $A00AE278, $D70DD2EE, $4E048354, $3903B3C2, $A7672661, $D06016F7, $4969474D, $3E6E77DB,
    $AED16A4A, $D9D65ADC, $40DF0B66, $37D83BF0, $A9BCAE53, $DEBB9EC5, $47B2CF7F, $30B5FFE9,
    $BDBDF21C, $CABAC28A, $53B39330, $24B4A3A6, $BAD03605, $CDD70693, $54DE5729, $23D967BF,
    $B3667A2E, $C4614AB8, $5D681B02, $2A6F2B94, $B40BBE37, $C30C8EA1, $5A05DF1B, $2D02EF8D
  );

  { Domain separation tag for hierarchical CombinedHash: 'C3TK' }
  cCombinedDomainTag: LongWord = $4B543343;

  { Quantized fixed-point sentinels }
  cFixedTagFinite: Byte = $00;
  cFixedTagNaN: Byte    = $01;
  cFixedTagPosInf: Byte = $02;
  cFixedTagNegInf: Byte = $03;

  { Safe clamp bound before Trunc() into Int64 (~4.5e15 fits exact in Double) }
  cMaxSafeFixedDouble: Double = 4503599627370495.0;

{-------------------------------------------------------------------------------
  Internal little-endian buffer read/write helpers
-------------------------------------------------------------------------------}

procedure WriteU32LE(P: PByte; Value: LongWord);
begin
  P^ := Byte(Value and $FF);
  Inc(P);
  P^ := Byte((Value shr 8) and $FF);
  Inc(P);
  P^ := Byte((Value shr 16) and $FF);
  Inc(P);
  P^ := Byte((Value shr 24) and $FF);
end;

function ReadU32LE(P: PByte): LongWord;
var
  B0, B1, B2, B3: LongWord;
begin
  B0 := P^; Inc(P);
  B1 := P^; Inc(P);
  B2 := P^; Inc(P);
  B3 := P^;
  Result := B0 or (B1 shl 8) or (B2 shl 16) or (B3 shl 24);
end;

procedure WriteU64LE(P: PByte; Value: UInt64);
var
  Parts: TDesyncUInt64Rec;
begin
  Parts.Lo := 0;
  Parts.Hi := 0;
  Move(Value, Parts, SizeOf(Parts));
  WriteU32LE(P, Parts.Lo);
  Inc(P, 4);
  WriteU32LE(P, Parts.Hi);
end;

function ReadU64LE(P: PByte): UInt64;
var
  Parts: TDesyncUInt64Rec;
begin
  Parts.Lo := ReadU32LE(P);
  Inc(P, 4);
  Parts.Hi := ReadU32LE(P);
  Result := 0;
  Move(Parts, Result, SizeOf(Result));
end;

procedure AppendHex32ToBuf(Value: LongWord; var Dest: string; Offset: Integer);
begin
  Dest[Offset + 0] := Char(cHexDigits[(Value shr 28) and $0F]);
  Dest[Offset + 1] := Char(cHexDigits[(Value shr 24) and $0F]);
  Dest[Offset + 2] := Char(cHexDigits[(Value shr 20) and $0F]);
  Dest[Offset + 3] := Char(cHexDigits[(Value shr 16) and $0F]);
  Dest[Offset + 4] := Char(cHexDigits[(Value shr 12) and $0F]);
  Dest[Offset + 5] := Char(cHexDigits[(Value shr 8) and $0F]);
  Dest[Offset + 6] := Char(cHexDigits[(Value shr 4) and $0F]);
  Dest[Offset + 7] := Char(cHexDigits[Value and $0F]);
end;

function EscapeJSONString(const S: string): string;
var
  I, Len: Integer;
  C: Byte;
begin
  Len := Length(S);
  Result := '';
  for I := 1 to Len do
  begin
    C := Byte(S[I]);
    case C of
      $22: Result := Result + '\"';
      $5C: Result := Result + '\\';
      $08: Result := Result + '\b';
      $0C: Result := Result + '\f';
      $0A: Result := Result + '\n';
      $0D: Result := Result + '\r';
      $09: Result := Result + '\t';
    else
      if C < $20 then
        Result := Result + '\u00' +
          Char(cHexDigits[(C shr 4) and $0F]) +
          Char(cHexDigits[C and $0F])
      else
        Result := Result + S[I];
    end;
  end;
end;

function BoolToJSON(Value: Boolean): string;
begin
  if Value then
    Result := 'true'
  else
    Result := 'false';
end;

function PadRightStr(const S: string; Width: Integer): string;
var
  PadLen: Integer;
begin
  PadLen := Width - Length(S);
  if PadLen > 0 then
    Result := S + StringOfChar(' ', PadLen)
  else
    Result := S;
end;

{-------------------------------------------------------------------------------
  Standalone IEEE-754 normalization & hashing helpers
-------------------------------------------------------------------------------}

function NormalizeSingleBits(Value: Single): LongWord;
var
  Bits: LongWord;
begin
  Bits := 0;
  Move(Value, Bits, SizeOf(Bits));
  { Normalize -0.0 ($80000000) -> +0.0 ($00000000) }
  if Bits = $80000000 then
    Bits := $00000000
  { Canonicalize any NaN payload -> positive quiet NaN ($7FC00000) }
  else if ((Bits and $7F800000) = $7F800000) and ((Bits and $007FFFFF) <> 0) then
    Bits := $7FC00000;
  Result := Bits;
end;

procedure NormalizeDoubleBits(Value: Double; out LoBits, HiBits: LongWord);
var
  Parts: TDesyncUInt64Rec;
begin
  Parts.Lo := 0;
  Parts.Hi := 0;
  Move(Value, Parts, SizeOf(Parts));
  { Normalize -0.0 ($80000000_00000000) -> +0.0 ($00000000_00000000) }
  if (Parts.Hi = $80000000) and (Parts.Lo = 0) then
  begin
    Parts.Hi := 0;
    Parts.Lo := 0;
  end
  { Canonicalize any NaN payload -> positive quiet NaN ($7FF80000_00000000) }
  else if ((Parts.Hi and $7FF00000) = $7FF00000) and
          (((Parts.Hi and $000FFFFF) <> 0) or (Parts.Lo <> 0)) then
  begin
    Parts.Hi := $7FF80000;
    Parts.Lo := 0;
  end;
  LoBits := Parts.Lo;
  HiBits := Parts.Hi;
end;

function ComputeFNV1a64(const Data; Size: Integer): UInt64;
var
  P: PByte;
  H: UInt64;
  I: Integer;
begin
  H := cFNV1a64OffsetBasis;
  if Size > 0 then
  begin
    P := @Data;
    for I := 0 to Size - 1 do
    begin
      H := (H xor UInt64(P^)) * cFNV1a64Prime;
      Inc(P);
    end;
  end;
  Result := H;
end;

function ComputeCRC32(const Data; Size: Integer): LongWord;
var
  P: PByte;
  C: LongWord;
  I: Integer;
begin
  C := $FFFFFFFF;
  if Size > 0 then
  begin
    P := @Data;
    for I := 0 to Size - 1 do
    begin
      C := cCRC32Table[(C xor P^) and $FF] xor (C shr 8);
      Inc(P);
    end;
  end;
  Result := C xor $FFFFFFFF;
end;

function ComputeStateDigest(const Data; Size: Integer): TStateDigest;
var
  Hasher: TStateHasher;
begin
  Hasher := TStateHasher.Create;
  try
    Hasher.AddBytes(Data, Size);
    Result := Hasher.GetDigest;
  finally
    Hasher.Free;
  end;
end;

function DigestEqual(const A, B: TStateDigest): Boolean;
begin
  Result := (A.FNV64 = B.FNV64) and (A.CRC32 = B.CRC32) and
            (A.ByteCount = B.ByteCount);
end;

{-------------------------------------------------------------------------------
  Hex & string formatting helpers
-------------------------------------------------------------------------------}

function Hash64ToHex(Value: UInt64): string;
var
  Parts: TDesyncUInt64Rec;
begin
  Parts.Lo := 0;
  Parts.Hi := 0;
  Move(Value, Parts, SizeOf(Parts));
  Result := '';
  SetLength(Result, 16);
  AppendHex32ToBuf(Parts.Hi, Result, 1);
  AppendHex32ToBuf(Parts.Lo, Result, 9);
end;

function CRC32ToHex(Value: LongWord): string;
begin
  Result := '';
  SetLength(Result, 8);
  AppendHex32ToBuf(Value, Result, 1);
end;

function DigestToHex(const Digest: TStateDigest): string;
begin
  Result := Hash64ToHex(Digest.FNV64) + ':' + CRC32ToHex(Digest.CRC32);
end;

function DesyncSubsystemName(Subsystem: TDesyncSubsystem): string;
begin
  case Subsystem of
    dsRng:       Result := 'RNG';
    dsUnits:     Result := 'Units';
    dsResources: Result := 'Resources';
    dsBuildings: Result := 'Buildings';
    dsOrders:    Result := 'Orders';
    dsCombined:  Result := 'Combined';
  else
    Result := 'Unknown';
  end;
end;

function DesyncSubsystemsToString(Subsystems: TDesyncSubsystems): string;
var
  S: TDesyncSubsystem;
begin
  Result := '';
  for S := Low(TDesyncSubsystem) to High(TDesyncSubsystem) do
  begin
    if S in Subsystems then
    begin
      if Result <> '' then
        Result := Result + ', ';
      Result := Result + DesyncSubsystemName(S);
    end;
  end;
  if Result = '' then
    Result := 'None';
end;

function DesyncCompareStatusToString(Status: TDesyncCompareStatus): string;
begin
  case Status of
    dcsMatch:        Result := 'MATCH';
    dcsDesynced:     Result := 'DESYNCED';
    dcsTickNotFound: Result := 'TICK_NOT_FOUND';
    dcsTickInFuture: Result := 'TICK_IN_FUTURE';
  else
    Result := 'UNKNOWN';
  end;
end;

{-------------------------------------------------------------------------------
  TStateHasher
-------------------------------------------------------------------------------}

constructor TStateHasher.Create;
begin
  inherited Create;
  Reset;
end;

procedure TStateHasher.Reset;
begin
  FFNV64 := cFNV1a64OffsetBasis;
  FCRC32 := $FFFFFFFF;
  FByteCount := 0;
end;

procedure TStateHasher.AddBytes(const Data; Size: Integer);
var
  P: PByte;
  B: Byte;
  H: UInt64;
  C: LongWord;
  I: Integer;
begin
  if Size <= 0 then
    Exit;
  P := @Data;
  H := FFNV64;
  C := FCRC32;
  for I := 0 to Size - 1 do
  begin
    B := P^;
    H := (H xor UInt64(B)) * cFNV1a64Prime;
    C := cCRC32Table[(C xor B) and $FF] xor (C shr 8);
    Inc(P);
  end;
  FFNV64 := H;
  FCRC32 := C;
  FByteCount := FByteCount + UInt64(Size);
end;

procedure TStateHasher.AddBuffer(Data: Pointer; Size: Integer);
begin
  if (Data <> nil) and (Size > 0) then
    AddBytes(Data^, Size);
end;

procedure TStateHasher.AddByte(Value: Byte);
begin
  FFNV64 := (FFNV64 xor UInt64(Value)) * cFNV1a64Prime;
  FCRC32 := cCRC32Table[(FCRC32 xor Value) and $FF] xor (FCRC32 shr 8);
  FByteCount := FByteCount + 1;
end;

procedure TStateHasher.AddShortInt(Value: ShortInt);
begin
  AddByte(Byte(Value));
end;

procedure TStateHasher.AddBoolean(Value: Boolean);
begin
  if Value then
    AddByte(1)
  else
    AddByte(0);
end;

procedure TStateHasher.AddWord(Value: Word);
var
  Buf: array[0..1] of Byte;
begin
  Buf[0] := Byte(Value and $FF);
  Buf[1] := Byte((Value shr 8) and $FF);
  AddBytes(Buf, 2);
end;

procedure TStateHasher.AddSmallInt(Value: SmallInt);
begin
  AddWord(Word(Value));
end;

procedure TStateHasher.AddInt32(Value: LongInt);
begin
  AddUInt32(LongWord(Value));
end;

procedure TStateHasher.AddUInt32(Value: LongWord);
var
  Buf: array[0..3] of Byte;
begin
  WriteU32LE(@Buf[0], Value);
  AddBytes(Buf, 4);
end;

procedure TStateHasher.AddInteger(Value: Integer);
begin
  AddInt32(LongInt(Value));
end;

procedure TStateHasher.AddCardinal(Value: Cardinal);
begin
  AddUInt32(LongWord(Value));
end;

procedure TStateHasher.AddInt64(Value: Int64);
begin
  AddUInt64(UInt64(Value));
end;

procedure TStateHasher.AddUInt64(Value: UInt64);
var
  Buf: array[0..7] of Byte;
begin
  WriteU64LE(@Buf[0], Value);
  AddBytes(Buf, 8);
end;

procedure TStateHasher.AddSingle(Value: Single);
begin
  AddUInt32(NormalizeSingleBits(Value));
end;

procedure TStateHasher.AddDouble(Value: Double);
var
  LoBits, HiBits: LongWord;
  Buf: array[0..7] of Byte;
begin
  NormalizeDoubleBits(Value, LoBits, HiBits);
  WriteU32LE(@Buf[0], LoBits);
  WriteU32LE(@Buf[4], HiBits);
  AddBytes(Buf, 8);
end;

procedure TStateHasher.AddVec2F(X, Y: Single);
begin
  AddSingle(X);
  AddSingle(Y);
end;

procedure TStateHasher.AddVec3F(X, Y, Z: Single);
begin
  AddSingle(X);
  AddSingle(Y);
  AddSingle(Z);
end;

procedure TStateHasher.AddFixedPoint(Value: Double; PrecisionScale: Int64);
var
  LoBits, HiBits: LongWord;
  ExpBits: LongWord;
  Scaled: Double;
  Quantized: Int64;
begin
  NormalizeDoubleBits(Value, LoBits, HiBits);
  ExpBits := HiBits and $7FF00000;
  if ExpBits = $7FF00000 then
  begin
    { NaN or Infinity }
    if ((HiBits and $000FFFFF) <> 0) or (LoBits <> 0) then
      AddByte(cFixedTagNaN)
    else if (HiBits and $80000000) <> 0 then
      AddByte(cFixedTagNegInf)
    else
      AddByte(cFixedTagPosInf);
    Exit;
  end;

  if PrecisionScale <= 0 then
    PrecisionScale := 1;

  AddByte(cFixedTagFinite);
  if (HiBits = 0) and (LoBits = 0) then
  begin
    Quantized := 0;
  end
  else
  begin
    Scaled := Value * PrecisionScale;
    if Scaled >= cMaxSafeFixedDouble then
      Quantized := Trunc(cMaxSafeFixedDouble)
    else if Scaled <= -cMaxSafeFixedDouble then
      Quantized := -Trunc(cMaxSafeFixedDouble)
    else if Scaled >= 0.0 then
      Quantized := Trunc(Scaled + 0.5)
    else
      Quantized := Trunc(Scaled - 0.5);
  end;
  AddInt64(Quantized);
end;

procedure TStateHasher.AddQuantizedSingle(Value: Single; PrecisionScale: LongInt);
var
  AsDouble: Double;
begin
  AsDouble := Value;
  AddFixedPoint(AsDouble, Int64(PrecisionScale));
end;

procedure TStateHasher.AddAnsiString(const Value: AnsiString);
var
  Len: Integer;
begin
  Len := Length(Value);
  AddUInt32(LongWord(Len));
  if Len > 0 then
    AddBytes(Value[1], Len);
end;

procedure TStateHasher.AddString(const Value: string);
begin
  AddAnsiString(AnsiString(Value));
end;

procedure TStateHasher.AddDigest(const Value: TStateDigest);
begin
  AddUInt64(Value.FNV64);
  AddUInt32(Value.CRC32);
end;

function TStateHasher.GetFNV64: UInt64;
begin
  Result := FFNV64;
end;

function TStateHasher.GetCRC32: LongWord;
begin
  Result := FCRC32 xor $FFFFFFFF;
end;

function TStateHasher.GetByteCount: UInt64;
begin
  Result := FByteCount;
end;

function TStateHasher.GetDigest: TStateDigest;
begin
  Result.FNV64 := FFNV64;
  Result.CRC32 := FCRC32 xor $FFFFFFFF;
  Result.ByteCount := FByteCount;
end;

procedure TStateHasher.Finalize(out Digest: TStateDigest);
begin
  Digest.FNV64 := FFNV64;
  Digest.CRC32 := FCRC32 xor $FFFFFFFF;
  Digest.ByteCount := FByteCount;
end;

{-------------------------------------------------------------------------------
  Tick Checksum helpers & wire serialization
-------------------------------------------------------------------------------}

procedure InitTickChecksum(out Checksum: TTickChecksum; Tick: Int64;
  SimTimeMs: Int64);
begin
  FillChar(Checksum, SizeOf(Checksum), 0);
  Checksum.Tick := Tick;
  Checksum.SimTimeMs := SimTimeMs;
  Checksum.Valid := False;
end;

procedure CombineChecksumWithHasher(Hasher: TStateHasher;
  var Checksum: TTickChecksum);
begin
  Hasher.Reset;
  Hasher.AddUInt32(cCombinedDomainTag);
  Hasher.AddInt64(Checksum.Tick);
  Hasher.AddUInt64(Checksum.RngHash);
  Hasher.AddUInt32(Checksum.RngCRC32);
  Hasher.AddUInt64(Checksum.UnitsHash);
  Hasher.AddUInt32(Checksum.UnitsCRC32);
  Hasher.AddUInt64(Checksum.ResourcesHash);
  Hasher.AddUInt32(Checksum.ResourcesCRC32);
  Hasher.AddUInt64(Checksum.BuildingsHash);
  Hasher.AddUInt32(Checksum.BuildingsCRC32);
  Hasher.AddUInt64(Checksum.OrdersHash);
  Hasher.AddUInt32(Checksum.OrdersCRC32);
  Checksum.CombinedHash := Hasher.GetFNV64;
  Checksum.CombinedCRC32 := Hasher.GetCRC32;
  Checksum.Valid := True;
end;

procedure FinalizeTickChecksum(var Checksum: TTickChecksum);
var
  Hasher: TStateHasher;
begin
  Hasher := TStateHasher.Create;
  try
    CombineChecksumWithHasher(Hasher, Checksum);
  finally
    Hasher.Free;
  end;
end;

function CompareTickChecksums(const LocalChecksum, RemoteChecksum: TTickChecksum;
  out DivergentSubsystems: TDesyncSubsystems): Boolean;
begin
  DivergentSubsystems := [];
  if (LocalChecksum.RngHash <> RemoteChecksum.RngHash) or
     (LocalChecksum.RngCRC32 <> RemoteChecksum.RngCRC32) then
    Include(DivergentSubsystems, dsRng);

  if (LocalChecksum.UnitsHash <> RemoteChecksum.UnitsHash) or
     (LocalChecksum.UnitsCRC32 <> RemoteChecksum.UnitsCRC32) then
    Include(DivergentSubsystems, dsUnits);

  if (LocalChecksum.ResourcesHash <> RemoteChecksum.ResourcesHash) or
     (LocalChecksum.ResourcesCRC32 <> RemoteChecksum.ResourcesCRC32) then
    Include(DivergentSubsystems, dsResources);

  if (LocalChecksum.BuildingsHash <> RemoteChecksum.BuildingsHash) or
     (LocalChecksum.BuildingsCRC32 <> RemoteChecksum.BuildingsCRC32) then
    Include(DivergentSubsystems, dsBuildings);

  if (LocalChecksum.OrdersHash <> RemoteChecksum.OrdersHash) or
     (LocalChecksum.OrdersCRC32 <> RemoteChecksum.OrdersCRC32) then
    Include(DivergentSubsystems, dsOrders);

  if (LocalChecksum.CombinedHash <> RemoteChecksum.CombinedHash) or
     (LocalChecksum.CombinedCRC32 <> RemoteChecksum.CombinedCRC32) then
    Include(DivergentSubsystems, dsCombined);

  Result := (DivergentSubsystems = []);
end;

function SerializeTickChecksum(const Checksum: TTickChecksum;
  out WireBytes: TTickChecksumWireBytes): Integer;
var
  P: PByte;
begin
  FillChar(WireBytes, SizeOf(WireBytes), 0);
  P := @WireBytes[0];
  { Header: 8 bytes }
  WriteU32LE(P, cDesyncWireMagic);               Inc(P, 4);
  P^ := cDesyncWireVersion;                      Inc(P, 1);
  P^ := Checksum.PopulatedMask;                  Inc(P, 1);
  if Checksum.Valid then P^ := 1 else P^ := 0;   Inc(P, 1);
  P^ := 0;                                       Inc(P, 1); { reserved }

  { Tick & SimTimeMs: 16 bytes }
  WriteU64LE(P, UInt64(Checksum.Tick));          Inc(P, 8);
  WriteU64LE(P, UInt64(Checksum.SimTimeMs));     Inc(P, 8);

  { 6 x 64-bit FNV-1a hashes: 48 bytes }
  WriteU64LE(P, Checksum.RngHash);               Inc(P, 8);
  WriteU64LE(P, Checksum.UnitsHash);             Inc(P, 8);
  WriteU64LE(P, Checksum.ResourcesHash);         Inc(P, 8);
  WriteU64LE(P, Checksum.BuildingsHash);         Inc(P, 8);
  WriteU64LE(P, Checksum.OrdersHash);            Inc(P, 8);
  WriteU64LE(P, Checksum.CombinedHash);          Inc(P, 8);

  { 6 x 32-bit CRC32 digests: 24 bytes }
  WriteU32LE(P, Checksum.RngCRC32);              Inc(P, 4);
  WriteU32LE(P, Checksum.UnitsCRC32);            Inc(P, 4);
  WriteU32LE(P, Checksum.ResourcesCRC32);        Inc(P, 4);
  WriteU32LE(P, Checksum.BuildingsCRC32);        Inc(P, 4);
  WriteU32LE(P, Checksum.OrdersCRC32);           Inc(P, 4);
  WriteU32LE(P, Checksum.CombinedCRC32);

  Result := cDesyncWirePacketSize;
end;

function DeserializeTickChecksum(const Buffer; Size: Integer;
  out Checksum: TTickChecksum): Boolean;
var
  P: PByte;
  Magic: LongWord;
  Version: Byte;
  ValidByte: Byte;
begin
  InitTickChecksum(Checksum, -1, 0);
  Result := False;
  if Size < cDesyncWirePacketSize then
    Exit;

  P := @Buffer;
  Magic := ReadU32LE(P);                         Inc(P, 4);
  if Magic <> cDesyncWireMagic then
    Exit;

  Version := P^;                                 Inc(P, 1);
  if Version <> cDesyncWireVersion then
    Exit;

  Checksum.PopulatedMask := P^;                  Inc(P, 1);
  ValidByte := P^;                               Inc(P, 1);
  Checksum.Valid := (ValidByte <> 0);
  Inc(P, 1); { reserved }

  Checksum.Tick := Int64(ReadU64LE(P));          Inc(P, 8);
  Checksum.SimTimeMs := Int64(ReadU64LE(P));     Inc(P, 8);

  Checksum.RngHash := ReadU64LE(P);              Inc(P, 8);
  Checksum.UnitsHash := ReadU64LE(P);            Inc(P, 8);
  Checksum.ResourcesHash := ReadU64LE(P);        Inc(P, 8);
  Checksum.BuildingsHash := ReadU64LE(P);        Inc(P, 8);
  Checksum.OrdersHash := ReadU64LE(P);           Inc(P, 8);
  Checksum.CombinedHash := ReadU64LE(P);         Inc(P, 8);

  Checksum.RngCRC32 := ReadU32LE(P);             Inc(P, 4);
  Checksum.UnitsCRC32 := ReadU32LE(P);           Inc(P, 4);
  Checksum.ResourcesCRC32 := ReadU32LE(P);       Inc(P, 4);
  Checksum.BuildingsCRC32 := ReadU32LE(P);       Inc(P, 4);
  Checksum.OrdersCRC32 := ReadU32LE(P);          Inc(P, 4);
  Checksum.CombinedCRC32 := ReadU32LE(P);

  Result := True;
end;

{-------------------------------------------------------------------------------
  TDesyncRingBuffer
-------------------------------------------------------------------------------}

constructor TDesyncRingBuffer.Create(ACapacity: Integer);
begin
  inherited Create;
  if ACapacity < 1 then
    ACapacity := cDefaultDesyncRingCapacity;
  FCapacity := ACapacity;
  FIsPowerOfTwo := (FCapacity and (FCapacity - 1)) = 0;
  if FIsPowerOfTwo then
    FMask := FCapacity - 1
  else
    FMask := 0;
  SetLength(FEntries, FCapacity);
  Clear;
end;

destructor TDesyncRingBuffer.Destroy;
begin
  SetLength(FEntries, 0);
  inherited Destroy;
end;

function TDesyncRingBuffer.WrapIndex(Index: Integer): Integer;
begin
  if FIsPowerOfTwo then
    Result := Index and FMask
  else
  begin
    Result := Index mod FCapacity;
    if Result < 0 then
      Result := Result + FCapacity;
  end;
end;

function TDesyncRingBuffer.GetHasWrapped: Boolean;
begin
  Result := FTotalPushed > Int64(FCapacity);
end;

procedure TDesyncRingBuffer.Clear;
var
  I: Integer;
begin
  for I := 0 to FCapacity - 1 do
    InitTickChecksum(FEntries[I], -1, 0);
  FWriteIndex := 0;
  FCount := 0;
  FTotalPushed := 0;
  FOldestTick := -1;
  FLatestTick := -1;
end;

procedure TDesyncRingBuffer.Push(const Entry: TTickChecksum);
var
  Stored: TTickChecksum;
  OldestIdx: Integer;
begin
  Stored := Entry;
  Stored.Valid := True;
  FEntries[FWriteIndex] := Stored;
  FWriteIndex := WrapIndex(FWriteIndex + 1);
  if FCount < FCapacity then
    Inc(FCount);
  Inc(FTotalPushed);

  FLatestTick := Stored.Tick;
  if FCount > 0 then
  begin
    OldestIdx := WrapIndex(FWriteIndex - FCount);
    FOldestTick := FEntries[OldestIdx].Tick;
  end
  else
    FOldestTick := Stored.Tick;
end;

function TDesyncRingBuffer.TryGetByTick(Tick: Int64;
  out Entry: TTickChecksum): Boolean;
var
  Delta: Int64;
  GuessIdx: Integer;
  Lo, Hi, Mid, SlotIdx: Integer;
  OldestIdx: Integer;
  MidTick: Int64;
  I: Integer;
begin
  InitTickChecksum(Entry, -1, 0);
  Result := False;
  if FCount <= 0 then
    Exit;

  { O(1) fast path for dense contiguous ticks (0, 1, 2, ...) }
  if (Tick <= FLatestTick) and (Tick >= FOldestTick) then
  begin
    Delta := FLatestTick - Tick;
    if (Delta >= 0) and (Delta < Int64(FCount)) then
    begin
      GuessIdx := WrapIndex(FWriteIndex - 1 - Integer(Delta));
      if FEntries[GuessIdx].Valid and (FEntries[GuessIdx].Tick = Tick) then
      begin
        Entry := FEntries[GuessIdx];
        Result := True;
        Exit;
      end;
    end;
  end;

  { O(log N) binary search over monotonic ring entries (handles sparse ticks) }
  OldestIdx := WrapIndex(FWriteIndex - FCount);
  Lo := 0;
  Hi := FCount - 1;
  while Lo <= Hi do
  begin
    Mid := Lo + ((Hi - Lo) shr 1);
    SlotIdx := WrapIndex(OldestIdx + Mid);
    MidTick := FEntries[SlotIdx].Tick;
    if FEntries[SlotIdx].Valid and (MidTick = Tick) then
    begin
      Entry := FEntries[SlotIdx];
      Result := True;
      Exit;
    end
    else if MidTick < Tick then
      Lo := Mid + 1
    else
      Hi := Mid - 1;
  end;

  { Fallback reverse scan for non-monotonic inserts }
  for I := 0 to FCount - 1 do
  begin
    SlotIdx := WrapIndex(FWriteIndex - 1 - I);
    if FEntries[SlotIdx].Valid and (FEntries[SlotIdx].Tick = Tick) then
    begin
      Entry := FEntries[SlotIdx];
      Result := True;
      Exit;
    end;
  end;
end;

function TDesyncRingBuffer.GetAtAge(AgeFromNewest: Integer;
  out Entry: TTickChecksum): Boolean;
var
  SlotIdx: Integer;
begin
  InitTickChecksum(Entry, -1, 0);
  if (AgeFromNewest < 0) or (AgeFromNewest >= FCount) then
  begin
    Result := False;
    Exit;
  end;
  SlotIdx := WrapIndex(FWriteIndex - 1 - AgeFromNewest);
  Entry := FEntries[SlotIdx];
  Result := Entry.Valid;
end;

function TDesyncRingBuffer.GetOldest(out Entry: TTickChecksum): Boolean;
begin
  if FCount <= 0 then
  begin
    InitTickChecksum(Entry, -1, 0);
    Result := False;
  end
  else
    Result := GetAtAge(FCount - 1, Entry);
end;

function TDesyncRingBuffer.GetLatest(out Entry: TTickChecksum): Boolean;
begin
  if FCount <= 0 then
  begin
    InitTickChecksum(Entry, -1, 0);
    Result := False;
  end
  else
    Result := GetAtAge(0, Entry);
end;

function TDesyncRingBuffer.GetAllEntries: TTickChecksumArray;
var
  OldestIdx, I, SlotIdx: Integer;
begin
  Result := nil;
  SetLength(Result, FCount);
  if FCount <= 0 then
    Exit;
  OldestIdx := WrapIndex(FWriteIndex - FCount);
  for I := 0 to FCount - 1 do
  begin
    SlotIdx := WrapIndex(OldestIdx + I);
    Result[I] := FEntries[SlotIdx];
  end;
end;

function TDesyncRingBuffer.GetEntriesUpToTick(TargetTick: Int64;
  MaxCount: Integer): TTickChecksumArray;
var
  All: TTickChecksumArray;
  EndIdx, StartIdx, OutLen, I: Integer;
begin
  Result := nil;
  if (FCount <= 0) or (MaxCount <= 0) then
    Exit;
  All := GetAllEntries;
  EndIdx := -1;
  for I := High(All) downto 0 do
  begin
    if All[I].Valid and (All[I].Tick <= TargetTick) then
    begin
      EndIdx := I;
      Break;
    end;
  end;
  if EndIdx < 0 then
    Exit;
  StartIdx := EndIdx - MaxCount + 1;
  if StartIdx < 0 then
    StartIdx := 0;
  OutLen := EndIdx - StartIdx + 1;
  SetLength(Result, OutLen);
  for I := 0 to OutLen - 1 do
    Result[I] := All[StartIdx + I];
end;

{-------------------------------------------------------------------------------
  Session Metadata, Event Initialization, and Report Formatters
-------------------------------------------------------------------------------}

function DefaultDesyncSessionMetadata: TDesyncSessionMetadata;
begin
  Result.SessionId := 'session-default';
  Result.MapName := 'unknown';
  Result.GameMode := 'LAN';
  Result.LocalPeerId := 0;
  Result.LocalPeerName := 'LocalPlayer';
  Result.EngineBuild := cDesyncDefaultEngineBuild;
  Result.ScriptChecksum := '';
  Result.InitialRandomSeed := 0;
end;

procedure InitDesyncEventRecord(out Event: TDesyncEventRecord);
begin
  Event.HasDesync := False;
  Event.PeerId := -1;
  Event.PeerName := '';
  Event.FirstDivergentTick := -1;
  Event.DivergentSubsystems := [];
  InitTickChecksum(Event.LocalChecksum, -1, 0);
  InitTickChecksum(Event.RemoteChecksum, -1, 0);
  Event.HasLastMatchingTick := False;
  Event.LastMatchingTick := -1;
  InitTickChecksum(Event.LastMatchingChecksum, -1, 0);
  Event.TotalComparisons := 0;
  Event.TotalMatches := 0;
  Event.TotalMismatches := 0;
end;

procedure InitComparisonResult(out Res: TDesyncComparisonResult);
begin
  Res.Status := dcsTickNotFound;
  Res.PeerId := -1;
  Res.PeerName := '';
  Res.Tick := -1;
  Res.DivergentSubsystems := [];
  Res.IsFirstDivergence := False;
  Res.FirstDivergentTick := -1;
  Res.FirstDivergentSubsystems := [];
  InitTickChecksum(Res.LocalChecksum, -1, 0);
  InitTickChecksum(Res.RemoteChecksum, -1, 0);
end;

procedure GetSubsystemHashes(const C: TTickChecksum; Subsystem: TDesyncSubsystem;
  out Hash64: UInt64; out CRC: LongWord);
begin
  case Subsystem of
    dsRng:
      begin
        Hash64 := C.RngHash;
        CRC := C.RngCRC32;
      end;
    dsUnits:
      begin
        Hash64 := C.UnitsHash;
        CRC := C.UnitsCRC32;
      end;
    dsResources:
      begin
        Hash64 := C.ResourcesHash;
        CRC := C.ResourcesCRC32;
      end;
    dsBuildings:
      begin
        Hash64 := C.BuildingsHash;
        CRC := C.BuildingsCRC32;
      end;
    dsOrders:
      begin
        Hash64 := C.OrdersHash;
        CRC := C.OrdersCRC32;
      end;
  else
    Hash64 := C.CombinedHash;
    CRC := C.CombinedCRC32;
  end;
end;

function FormatDesyncReportText(const Metadata: TDesyncSessionMetadata;
  const Event: TDesyncEventRecord;
  const ContextHistory: TTickChecksumArray): string;
const
  cNL = #13#10;
var
  Lines: TStringList;
  S: TDesyncSubsystem;
  LHash, RHash: UInt64;
  LCRC, RCRC: LongWord;
  StatusStr: string;
  I: Integer;
begin
  Lines := TStringList.Create;
  try
    Lines.Add('==============================================================================');
    Lines.Add('COSSACKS 3 DESYNC INSPECTOR REPORT (v' + cDesyncInspectorVersion + ')');
    Lines.Add('==============================================================================');
    if Event.HasDesync then
      Lines.Add('Status               : DESYNC DETECTED')
    else
      Lines.Add('Status               : IN SYNC (NO DESYNC RECORDED)');

    Lines.Add('Session ID           : ' + Metadata.SessionId);
    Lines.Add('Map                  : ' + Metadata.MapName);
    Lines.Add('Game Mode            : ' + Metadata.GameMode);
    Lines.Add('Engine Build         : ' + Metadata.EngineBuild);
    Lines.Add('Local Peer           : ' + Metadata.LocalPeerName +
      ' (PeerId=' + IntToStr(Metadata.LocalPeerId) + ')');
    if Metadata.ScriptChecksum <> '' then
      Lines.Add('Script Checksum      : ' + Metadata.ScriptChecksum);
    Lines.Add('Initial Random Seed  : ' + IntToStr(Metadata.InitialRandomSeed));
    Lines.Add('Comparisons          : ' + IntToStr(Event.TotalComparisons) +
      ' (Matches=' + IntToStr(Event.TotalMatches) +
      ', Mismatches=' + IntToStr(Event.TotalMismatches) + ')');

    if Event.HasDesync then
    begin
      Lines.Add('------------------------------------------------------------------------------');
      Lines.Add('First Divergent Tick : ' + IntToStr(Event.FirstDivergentTick));
      Lines.Add('Sim Time (ms)        : ' + IntToStr(Event.LocalChecksum.SimTimeMs));
      Lines.Add('Remote Peer          : ' + Event.PeerName +
        ' (PeerId=' + IntToStr(Event.PeerId) + ')');
      Lines.Add('Divergent Subsystems : ' +
        DesyncSubsystemsToString(Event.DivergentSubsystems));
      if Event.HasLastMatchingTick then
        Lines.Add('Last Matching Tick   : ' + IntToStr(Event.LastMatchingTick) +
          ' (Combined=' + Hash64ToHex(Event.LastMatchingChecksum.CombinedHash) + ')')
      else
        Lines.Add('Last Matching Tick   : None');

      Lines.Add('------------------------------------------------------------------------------');
      Lines.Add('Subsystem    | Status   | Local FNV-1a 64  | Remote FNV-1a 64 | Local CRC | Remote CRC');
      Lines.Add('-------------+----------+------------------+------------------+-----------+-----------');
      for S := Low(TDesyncSubsystem) to High(TDesyncSubsystem) do
      begin
        GetSubsystemHashes(Event.LocalChecksum, S, LHash, LCRC);
        GetSubsystemHashes(Event.RemoteChecksum, S, RHash, RCRC);
        if S in Event.DivergentSubsystems then
          StatusStr := 'MISMATCH'
        else
          StatusStr := 'MATCH';
        Lines.Add(
          PadRightStr(DesyncSubsystemName(S), 12) + ' | ' +
          PadRightStr(StatusStr, 8) + ' | ' +
          Hash64ToHex(LHash) + ' | ' +
          Hash64ToHex(RHash) + ' | ' +
          PadRightStr(CRC32ToHex(LCRC), 9) + ' | ' +
          CRC32ToHex(RCRC)
        );
      end;
    end;

    if Length(ContextHistory) > 0 then
    begin
      Lines.Add('------------------------------------------------------------------------------');
      Lines.Add('Local History Context (' + IntToStr(Length(ContextHistory)) + ' ticks):');
      Lines.Add('Tick       | Combined FNV-1a 64 | Combined CRC | RNG FNV-1a 64    | Units FNV-1a 64');
      Lines.Add('-----------+--------------------+--------------+------------------+------------------');
      for I := 0 to High(ContextHistory) do
      begin
        Lines.Add(
          PadRightStr(IntToStr(ContextHistory[I].Tick), 10) + ' | ' +
          PadRightStr(Hash64ToHex(ContextHistory[I].CombinedHash), 18) + ' | ' +
          PadRightStr(CRC32ToHex(ContextHistory[I].CombinedCRC32), 12) + ' | ' +
          Hash64ToHex(ContextHistory[I].RngHash) + ' | ' +
          Hash64ToHex(ContextHistory[I].UnitsHash)
        );
      end;
    end;

    Lines.Add('==============================================================================');
    Result := '';
    for I := 0 to Lines.Count - 1 do
    begin
      if I > 0 then
        Result := Result + cNL;
      Result := Result + Lines[I];
    end;
  finally
    Lines.Free;
  end;
end;

function FormatDesyncReportJSON(const Metadata: TDesyncSessionMetadata;
  const Event: TDesyncEventRecord;
  const ContextHistory: TTickChecksumArray): string;
const
  cNL = #13#10;
var
  Lines: TStringList;
  S: TDesyncSubsystem;
  LHash, RHash: UInt64;
  LCRC, RCRC: LongWord;
  DivArr: string;
  Comma: string;
  I: Integer;
begin
  Lines := TStringList.Create;
  try
    Lines.Add('{');
    Lines.Add('  "schema_version": "1.0",');
    Lines.Add('  "inspector_version": "' + EscapeJSONString(cDesyncInspectorVersion) + '",');
    if Event.HasDesync then
      Lines.Add('  "status": "desynced",')
    else
      Lines.Add('  "status": "in_sync",');

    Lines.Add('  "session": {');
    Lines.Add('    "session_id": "' + EscapeJSONString(Metadata.SessionId) + '",');
    Lines.Add('    "map_name": "' + EscapeJSONString(Metadata.MapName) + '",');
    Lines.Add('    "game_mode": "' + EscapeJSONString(Metadata.GameMode) + '",');
    Lines.Add('    "local_peer_id": ' + IntToStr(Metadata.LocalPeerId) + ',');
    Lines.Add('    "local_peer_name": "' + EscapeJSONString(Metadata.LocalPeerName) + '",');
    Lines.Add('    "engine_build": "' + EscapeJSONString(Metadata.EngineBuild) + '",');
    Lines.Add('    "script_checksum": "' + EscapeJSONString(Metadata.ScriptChecksum) + '",');
    Lines.Add('    "initial_random_seed": ' + IntToStr(Metadata.InitialRandomSeed));
    Lines.Add('  },');

    DivArr := '[';
    for S := Low(TDesyncSubsystem) to High(TDesyncSubsystem) do
    begin
      if S in Event.DivergentSubsystems then
      begin
        if DivArr <> '[' then
          DivArr := DivArr + ', ';
        DivArr := DivArr + '"' + EscapeJSONString(DesyncSubsystemName(S)) + '"';
      end;
    end;
    DivArr := DivArr + ']';

    Lines.Add('  "summary": {');
    Lines.Add('    "has_desync": ' + BoolToJSON(Event.HasDesync) + ',');
    Lines.Add('    "first_divergent_tick": ' + IntToStr(Event.FirstDivergentTick) + ',');
    Lines.Add('    "sim_time_ms": ' + IntToStr(Event.LocalChecksum.SimTimeMs) + ',');
    Lines.Add('    "remote_peer_id": ' + IntToStr(Event.PeerId) + ',');
    Lines.Add('    "remote_peer_name": "' + EscapeJSONString(Event.PeerName) + '",');
    Lines.Add('    "divergent_subsystems": ' + DivArr + ',');
    Lines.Add('    "has_last_matching_tick": ' + BoolToJSON(Event.HasLastMatchingTick) + ',');
    Lines.Add('    "last_matching_tick": ' + IntToStr(Event.LastMatchingTick) + ',');
    Lines.Add('    "total_comparisons": ' + IntToStr(Event.TotalComparisons) + ',');
    Lines.Add('    "total_matches": ' + IntToStr(Event.TotalMatches) + ',');
    Lines.Add('    "total_mismatches": ' + IntToStr(Event.TotalMismatches));
    Lines.Add('  },');

    Lines.Add('  "subsystems": {');
    for S := Low(TDesyncSubsystem) to High(TDesyncSubsystem) do
    begin
      GetSubsystemHashes(Event.LocalChecksum, S, LHash, LCRC);
      GetSubsystemHashes(Event.RemoteChecksum, S, RHash, RCRC);
      if S < High(TDesyncSubsystem) then
        Comma := ','
      else
        Comma := '';
      Lines.Add('    "' + LowerCase(DesyncSubsystemName(S)) + '": {');
      Lines.Add('      "match": ' + BoolToJSON(not (S in Event.DivergentSubsystems)) + ',');
      Lines.Add('      "local_fnv64": "' + Hash64ToHex(LHash) + '",');
      Lines.Add('      "remote_fnv64": "' + Hash64ToHex(RHash) + '",');
      Lines.Add('      "local_crc32": "' + CRC32ToHex(LCRC) + '",');
      Lines.Add('      "remote_crc32": "' + CRC32ToHex(RCRC) + '"');
      Lines.Add('    }' + Comma);
    end;
    Lines.Add('  },');

    Lines.Add('  "local_history_context": [');
    for I := 0 to High(ContextHistory) do
    begin
      if I < High(ContextHistory) then
        Comma := ','
      else
        Comma := '';
      Lines.Add('    {');
      Lines.Add('      "tick": ' + IntToStr(ContextHistory[I].Tick) + ',');
      Lines.Add('      "sim_time_ms": ' + IntToStr(ContextHistory[I].SimTimeMs) + ',');
      Lines.Add('      "rng_fnv64": "' + Hash64ToHex(ContextHistory[I].RngHash) + '",');
      Lines.Add('      "units_fnv64": "' + Hash64ToHex(ContextHistory[I].UnitsHash) + '",');
      Lines.Add('      "resources_fnv64": "' + Hash64ToHex(ContextHistory[I].ResourcesHash) + '",');
      Lines.Add('      "buildings_fnv64": "' + Hash64ToHex(ContextHistory[I].BuildingsHash) + '",');
      Lines.Add('      "orders_fnv64": "' + Hash64ToHex(ContextHistory[I].OrdersHash) + '",');
      Lines.Add('      "combined_fnv64": "' + Hash64ToHex(ContextHistory[I].CombinedHash) + '",');
      Lines.Add('      "combined_crc32": "' + CRC32ToHex(ContextHistory[I].CombinedCRC32) + '"');
      Lines.Add('    }' + Comma);
    end;
    Lines.Add('  ]');
    Lines.Add('}');

    Result := '';
    for I := 0 to Lines.Count - 1 do
    begin
      if I > 0 then
        Result := Result + cNL;
      Result := Result + Lines[I];
    end;
  finally
    Lines.Free;
  end;
end;

{-------------------------------------------------------------------------------
  TDesyncInspector
-------------------------------------------------------------------------------}

constructor TDesyncInspector.Create(ARingCapacity: Integer);
begin
  inherited Create;
  FRingBuffer := TDesyncRingBuffer.Create(ARingCapacity);
  FRngHasher := TStateHasher.Create;
  FUnitsHasher := TStateHasher.Create;
  FResourcesHasher := TStateHasher.Create;
  FBuildingsHasher := TStateHasher.Create;
  FOrdersHasher := TStateHasher.Create;
  FCombineHasher := TStateHasher.Create;
  FMetadata := DefaultDesyncSessionMetadata;
  Reset;
end;

destructor TDesyncInspector.Destroy;
begin
  FCombineHasher.Free;
  FOrdersHasher.Free;
  FBuildingsHasher.Free;
  FResourcesHasher.Free;
  FUnitsHasher.Free;
  FRngHasher.Free;
  FRingBuffer.Free;
  inherited Destroy;
end;

procedure TDesyncInspector.Reset;
begin
  FRingBuffer.Clear;
  FRngHasher.Reset;
  FUnitsHasher.Reset;
  FResourcesHasher.Reset;
  FBuildingsHasher.Reset;
  FOrdersHasher.Reset;
  FCombineHasher.Reset;
  InitDesyncEventRecord(FFirstEvent);
  FCurrentTick := -1;
  FCurrentSimTimeMs := 0;
  FCurrentPopulatedMask := 0;
  FTickActive := False;
  FLastMatchingTick := -1;
  FHasLastMatchingTick := False;
  InitTickChecksum(FLastMatchingChecksum, -1, 0);
end;

procedure TDesyncInspector.SetSessionMetadata(
  const Metadata: TDesyncSessionMetadata);
begin
  FMetadata := Metadata;
end;

function TDesyncInspector.GetHasDesync: Boolean;
begin
  Result := FFirstEvent.HasDesync;
end;

function TDesyncInspector.GetFirstDivergentTick: Int64;
begin
  Result := FFirstEvent.FirstDivergentTick;
end;

function TDesyncInspector.GetFirstDivergentSubsystems: TDesyncSubsystems;
begin
  Result := FFirstEvent.DivergentSubsystems;
end;

procedure TDesyncInspector.BeginTick(Tick: Int64; SimTimeMs: Int64);
begin
  FCurrentTick := Tick;
  FCurrentSimTimeMs := SimTimeMs;
  FCurrentPopulatedMask := 0;
  FTickActive := True;
  FRngHasher.Reset;
  FUnitsHasher.Reset;
  FResourcesHasher.Reset;
  FBuildingsHasher.Reset;
  FOrdersHasher.Reset;
end;

function TDesyncInspector.SubsystemHasher(
  Subsystem: TDesyncSubsystem): TStateHasher;
begin
  case Subsystem of
    dsRng:
      begin
        FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitRng;
        Result := FRngHasher;
      end;
    dsUnits:
      begin
        FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitUnits;
        Result := FUnitsHasher;
      end;
    dsResources:
      begin
        FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitResources;
        Result := FResourcesHasher;
      end;
    dsBuildings:
      begin
        FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitBuildings;
        Result := FBuildingsHasher;
      end;
    dsOrders:
      begin
        FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitOrders;
        Result := FOrdersHasher;
      end;
  else
    Result := FCombineHasher;
  end;
end;

procedure TDesyncInspector.HashRngSeed(Seed: LongInt; StreamId: LongInt);
begin
  FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitRng;
  FRngHasher.AddInt32(StreamId);
  FRngHasher.AddInt32(Seed);
end;

procedure TDesyncInspector.HashUnitState(UnitId: LongInt;
  OwnerPlayerId: Integer; PosX, PosY, PosZ: Single; Health: Single;
  StateTag: LongInt);
begin
  FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitUnits;
  FUnitsHasher.AddInt32(UnitId);
  FUnitsHasher.AddInteger(OwnerPlayerId);
  FUnitsHasher.AddVec3F(PosX, PosY, PosZ);
  FUnitsHasher.AddSingle(Health);
  FUnitsHasher.AddInt32(StateTag);
end;

procedure TDesyncInspector.HashPlayerResources(PlayerId: Integer;
  Food, Wood, Stone, Gold, Iron, Coal: Int64);
begin
  FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitResources;
  FResourcesHasher.AddInteger(PlayerId);
  FResourcesHasher.AddInt64(Food);
  FResourcesHasher.AddInt64(Wood);
  FResourcesHasher.AddInt64(Stone);
  FResourcesHasher.AddInt64(Gold);
  FResourcesHasher.AddInt64(Iron);
  FResourcesHasher.AddInt64(Coal);
end;

procedure TDesyncInspector.HashBuildingState(BuildingId: LongInt;
  OwnerPlayerId: Integer; PosX, PosZ: Single; Health: Single;
  BuildProgress: Single; QueueCount: Integer);
begin
  FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitBuildings;
  FBuildingsHasher.AddInt32(BuildingId);
  FBuildingsHasher.AddInteger(OwnerPlayerId);
  FBuildingsHasher.AddVec2F(PosX, PosZ);
  FBuildingsHasher.AddSingle(Health);
  FBuildingsHasher.AddSingle(BuildProgress);
  FBuildingsHasher.AddInteger(QueueCount);
end;

procedure TDesyncInspector.HashOrderAction(ActionTag: Byte; PlayerId: Integer;
  SubjectId: LongInt; TargetX, TargetZ: Single; Param1: LongInt);
begin
  FCurrentPopulatedMask := FCurrentPopulatedMask or cSubsystemBitOrders;
  FOrdersHasher.AddByte(ActionTag);
  FOrdersHasher.AddInteger(PlayerId);
  FOrdersHasher.AddInt32(SubjectId);
  FOrdersHasher.AddVec2F(TargetX, TargetZ);
  FOrdersHasher.AddInt32(Param1);
end;

function TDesyncInspector.EndTick: TTickChecksum;
var
  Mask: Byte;
begin
  InitTickChecksum(Result, FCurrentTick, FCurrentSimTimeMs);
  Mask := FCurrentPopulatedMask;
  if FRngHasher.ByteCount > 0 then Mask := Mask or cSubsystemBitRng;
  if FUnitsHasher.ByteCount > 0 then Mask := Mask or cSubsystemBitUnits;
  if FResourcesHasher.ByteCount > 0 then Mask := Mask or cSubsystemBitResources;
  if FBuildingsHasher.ByteCount > 0 then Mask := Mask or cSubsystemBitBuildings;
  if FOrdersHasher.ByteCount > 0 then Mask := Mask or cSubsystemBitOrders;

  Result.RngHash := FRngHasher.GetFNV64;
  Result.RngCRC32 := FRngHasher.GetCRC32;
  Result.UnitsHash := FUnitsHasher.GetFNV64;
  Result.UnitsCRC32 := FUnitsHasher.GetCRC32;
  Result.ResourcesHash := FResourcesHasher.GetFNV64;
  Result.ResourcesCRC32 := FResourcesHasher.GetCRC32;
  Result.BuildingsHash := FBuildingsHasher.GetFNV64;
  Result.BuildingsCRC32 := FBuildingsHasher.GetCRC32;
  Result.OrdersHash := FOrdersHasher.GetFNV64;
  Result.OrdersCRC32 := FOrdersHasher.GetCRC32;
  Result.PopulatedMask := Mask;

  CombineChecksumWithHasher(FCombineHasher, Result);
  FRingBuffer.Push(Result);
  FTickActive := False;
end;

procedure TDesyncInspector.RecordTickChecksum(const Checksum: TTickChecksum);
var
  CopyEntry: TTickChecksum;
begin
  CopyEntry := Checksum;
  if (CopyEntry.CombinedHash = 0) and (CopyEntry.CombinedCRC32 = 0) then
    CombineChecksumWithHasher(FCombineHasher, CopyEntry)
  else
    CopyEntry.Valid := True;
  FRingBuffer.Push(CopyEntry);
end;

function TDesyncInspector.ComparePeerTick(PeerId: Integer;
  const PeerName: string;
  const RemoteChecksum: TTickChecksum): TDesyncComparisonResult;
var
  LocalEntry: TTickChecksum;
  DivSubs: TDesyncSubsystems;
  IsEqual: Boolean;
begin
  InitComparisonResult(Result);
  Result.PeerId := PeerId;
  Result.PeerName := PeerName;
  Result.Tick := RemoteChecksum.Tick;
  Result.RemoteChecksum := RemoteChecksum;
  Result.FirstDivergentTick := FFirstEvent.FirstDivergentTick;
  Result.FirstDivergentSubsystems := FFirstEvent.DivergentSubsystems;

  if (FRingBuffer.Count = 0) or (RemoteChecksum.Tick > FRingBuffer.LatestTick) then
  begin
    Result.Status := dcsTickInFuture;
    Exit;
  end;

  if not FRingBuffer.TryGetByTick(RemoteChecksum.Tick, LocalEntry) then
  begin
    Result.Status := dcsTickNotFound;
    Exit;
  end;

  Result.LocalChecksum := LocalEntry;
  Inc(FFirstEvent.TotalComparisons);

  IsEqual := CompareTickChecksums(LocalEntry, RemoteChecksum, DivSubs);
  if IsEqual then
  begin
    Result.Status := dcsMatch;
    Result.DivergentSubsystems := [];
    Inc(FFirstEvent.TotalMatches);

    if (not FHasLastMatchingTick) or (LocalEntry.Tick > FLastMatchingTick) then
    begin
      if (not FFirstEvent.HasDesync) or
         (LocalEntry.Tick < FFirstEvent.FirstDivergentTick) then
      begin
        FLastMatchingTick := LocalEntry.Tick;
        FHasLastMatchingTick := True;
        FLastMatchingChecksum := LocalEntry;
      end;
    end;

    if FFirstEvent.HasDesync and
       (LocalEntry.Tick < FFirstEvent.FirstDivergentTick) and
       ((not FFirstEvent.HasLastMatchingTick) or
        (LocalEntry.Tick > FFirstEvent.LastMatchingTick)) then
    begin
      FFirstEvent.HasLastMatchingTick := True;
      FFirstEvent.LastMatchingTick := LocalEntry.Tick;
      FFirstEvent.LastMatchingChecksum := LocalEntry;
    end;
  end
  else
  begin
    Result.Status := dcsDesynced;
    Result.DivergentSubsystems := DivSubs;
    Inc(FFirstEvent.TotalMismatches);

    { Pinpoint exact earliest divergent tick (even if remote packets arrive out-of-order) }
    if (not FFirstEvent.HasDesync) or
       (LocalEntry.Tick < FFirstEvent.FirstDivergentTick) then
    begin
      FFirstEvent.HasDesync := True;
      FFirstEvent.PeerId := PeerId;
      FFirstEvent.PeerName := PeerName;
      FFirstEvent.FirstDivergentTick := LocalEntry.Tick;
      FFirstEvent.DivergentSubsystems := DivSubs;
      FFirstEvent.LocalChecksum := LocalEntry;
      FFirstEvent.RemoteChecksum := RemoteChecksum;

      if FHasLastMatchingTick and (FLastMatchingTick < LocalEntry.Tick) then
      begin
        FFirstEvent.HasLastMatchingTick := True;
        FFirstEvent.LastMatchingTick := FLastMatchingTick;
        FFirstEvent.LastMatchingChecksum := FLastMatchingChecksum;
      end
      else
      begin
        FFirstEvent.HasLastMatchingTick := False;
        FFirstEvent.LastMatchingTick := -1;
        InitTickChecksum(FFirstEvent.LastMatchingChecksum, -1, 0);
      end;

      Result.IsFirstDivergence := True;
    end;

    Result.FirstDivergentTick := FFirstEvent.FirstDivergentTick;
    Result.FirstDivergentSubsystems := FFirstEvent.DivergentSubsystems;
  end;
end;

function TDesyncInspector.ComparePeerTicks(PeerId: Integer;
  const PeerName: string;
  const RemoteChecksums: array of TTickChecksum): TDesyncComparisonResult;
var
  I: Integer;
  StepRes: TDesyncComparisonResult;
  HasDesyncInBatch: Boolean;
  EarliestBatchRes: TDesyncComparisonResult;
begin
  InitComparisonResult(Result);
  InitComparisonResult(EarliestBatchRes);
  HasDesyncInBatch := False;

  for I := Low(RemoteChecksums) to High(RemoteChecksums) do
  begin
    StepRes := ComparePeerTick(PeerId, PeerName, RemoteChecksums[I]);
    Result := StepRes;
    if StepRes.Status = dcsDesynced then
    begin
      if (not HasDesyncInBatch) or (StepRes.Tick < EarliestBatchRes.Tick) then
      begin
        EarliestBatchRes := StepRes;
        HasDesyncInBatch := True;
      end;
    end;
  end;

  if HasDesyncInBatch then
    Result := EarliestBatchRes;
end;

function TDesyncInspector.ExportDesyncReport(Format: TDesyncReportFormat;
  ContextTicksBefore: Integer): string;
var
  ContextHistory: TTickChecksumArray;
  TargetTick: Int64;
  CountWanted: Integer;
begin
  if ContextTicksBefore < 0 then
    ContextTicksBefore := 0;
  CountWanted := ContextTicksBefore + 1;

  if FFirstEvent.HasDesync then
    TargetTick := FFirstEvent.FirstDivergentTick
  else
    TargetTick := FRingBuffer.LatestTick;

  if TargetTick >= 0 then
    ContextHistory := FRingBuffer.GetEntriesUpToTick(TargetTick, CountWanted)
  else
    SetLength(ContextHistory, 0);

  if Format = drfJSON then
    Result := FormatDesyncReportJSON(FMetadata, FFirstEvent, ContextHistory)
  else
    Result := FormatDesyncReportText(FMetadata, FFirstEvent, ContextHistory);
end;

function TDesyncInspector.ExportDesyncReportToFile(const FilePath: string;
  Format: TDesyncReportFormat; ContextTicksBefore: Integer): Boolean;
var
  ReportStr: string;
  FS: TFileStream;
  DirPath: string;
begin
  Result := False;
  if FilePath = '' then
    Exit;
  try
    DirPath := ExtractFilePath(FilePath);
    if (DirPath <> '') and (not DirectoryExists(DirPath)) then
      ForceDirectories(DirPath);

    ReportStr := ExportDesyncReport(Format, ContextTicksBefore);
    FS := TFileStream.Create(FilePath, fmCreate);
    try
      if Length(ReportStr) > 0 then
        FS.WriteBuffer(ReportStr[1], Length(ReportStr));
    finally
      FS.Free;
    end;
    Result := True;
  except
    Result := False;
  end;
end;

{-------------------------------------------------------------------------------
  Built-in Self-Test Suite
-------------------------------------------------------------------------------}

function RunDesyncInspectorSelfTest(out SummaryReport: string): Boolean;
var
  Log: TStringList;
  PassedCount, FailedCount: Integer;

  procedure Check(Condition: Boolean; const TestName, Detail: string);
  begin
    if Condition then
    begin
      Inc(PassedCount);
      Log.Add('[PASS] ' + TestName);
    end
    else
    begin
      Inc(FailedCount);
      Log.Add('[FAIL] ' + TestName + ' :: ' + Detail);
    end;
  end;

  procedure TestKnownAnswerVectors;
  var
    EmptyBuf: Byte;
    S1, S2, S3: AnsiString;
    H0, H1, H2: UInt64;
    C0, C3: LongWord;
  begin
    EmptyBuf := 0;
    S1 := 'a';
    S2 := 'foobar';
    S3 := '123456789';

    H0 := ComputeFNV1a64(EmptyBuf, 0);
    H1 := ComputeFNV1a64(S1[1], Length(S1));
    H2 := ComputeFNV1a64(S2[1], Length(S2));
    C0 := ComputeCRC32(EmptyBuf, 0);
    C3 := ComputeCRC32(S3[1], Length(S3));

    Check(Hash64ToHex(H0) = 'CBF29CE484222325',
      'KAT: FNV-1a 64-bit empty string',
      'Got ' + Hash64ToHex(H0));
    Check(Hash64ToHex(H1) = 'AF63DC4C8601EC8C',
      'KAT: FNV-1a 64-bit "a"',
      'Got ' + Hash64ToHex(H1));
    Check(Hash64ToHex(H2) = '85944171F73967E8',
      'KAT: FNV-1a 64-bit "foobar"',
      'Got ' + Hash64ToHex(H2));
    Check(C0 = $00000000,
      'KAT: IEEE 802.3 CRC32 empty string',
      'Got ' + CRC32ToHex(C0));
    Check(C3 = $CBF43926,
      'KAT: IEEE 802.3 CRC32 "123456789"',
      'Got ' + CRC32ToHex(C3));
  end;

  procedure TestIncrementalDeterminism;
  var
    H1, H2, H3: TStateHasher;
    Payload: AnsiString;
    I: Integer;
    D1, D2, D3: TStateDigest;
  begin
    Payload := 'Cossacks3-Lockstep-Deterministic-Stream-2026!';
    H1 := TStateHasher.Create;
    H2 := TStateHasher.Create;
    H3 := TStateHasher.Create;
    try
      { One-shot vs 1-byte incremental vs chunked }
      H1.AddBytes(Payload[1], Length(Payload));
      for I := 1 to Length(Payload) do
        H2.AddByte(Byte(Payload[I]));
      H3.AddBytes(Payload[1], 10);
      H3.AddBytes(Payload[11], 15);
      H3.AddBytes(Payload[26], Length(Payload) - 25);

      D1 := H1.GetDigest;
      D2 := H2.GetDigest;
      D3 := H3.GetDigest;
      Check(DigestEqual(D1, D2) and DigestEqual(D1, D3),
        'Determinism: one-shot == byte-by-byte == chunked',
        DigestToHex(D1) + ' vs ' + DigestToHex(D2) + ' vs ' + DigestToHex(D3));

      { String framing prevents concatenation collision }
      H1.Reset;
      H1.AddString('ab');
      H1.AddString('c');
      H2.Reset;
      H2.AddString('a');
      H2.AddString('bc');
      Check(not DigestEqual(H1.GetDigest, H2.GetDigest),
        'Determinism: length-prefixed strings resist boundary collision',
        'Collision between ("ab","c") and ("a","bc")');

      { Boolean normalization }
      H1.Reset;
      H1.AddBoolean(True);
      H1.AddBoolean(False);
      H2.Reset;
      H2.AddByte(1);
      H2.AddByte(0);
      Check(DigestEqual(H1.GetDigest, H2.GetDigest),
        'Determinism: Boolean canonical encoding (1/0)',
        DigestToHex(H1.GetDigest) + ' vs ' + DigestToHex(H2.GetDigest));
    finally
      H3.Free;
      H2.Free;
      H1.Free;
    end;
  end;

  procedure TestFloatNormalization;
  var
    HPos, HNeg: TStateHasher;
    PosZeroS, NegZeroS, NaN1S, NaN2S, OneS, NegOneS: Single;
    PosZeroD, NegZeroD, NaN1D, NaN2D: Double;
    BitsS: LongWord;
    PartsD: TDesyncUInt64Rec;
  begin
    HPos := TStateHasher.Create;
    HNeg := TStateHasher.Create;
    try
      PosZeroS := 0.0;
      NegZeroS := 0.0;
      NaN1S := 0.0;
      NaN2S := 0.0;
      PosZeroD := 0.0;
      NegZeroD := 0.0;
      NaN1D := 0.0;
      NaN2D := 0.0;
      { Construct exact IEEE-754 +0.0 and -0.0 via raw bit patterns }
      BitsS := $00000000; Move(BitsS, PosZeroS, SizeOf(PosZeroS));
      BitsS := $80000000; Move(BitsS, NegZeroS, SizeOf(NegZeroS));
      OneS := 1.0;
      NegOneS := -1.0;

      HPos.Reset; HPos.AddSingle(PosZeroS);
      HNeg.Reset; HNeg.AddSingle(NegZeroS);
      Check(DigestEqual(HPos.GetDigest, HNeg.GetDigest) and
            (NormalizeSingleBits(NegZeroS) = $00000000),
        'Float Norm: Single -0.0 -> +0.0 identical digest',
        DigestToHex(HPos.GetDigest) + ' vs ' + DigestToHex(HNeg.GetDigest));

      HPos.Reset; HPos.AddSingle(OneS);
      HNeg.Reset; HNeg.AddSingle(NegOneS);
      Check(not DigestEqual(HPos.GetDigest, HNeg.GetDigest),
        'Float Norm: Single +1.0 <> -1.0 distinct digests',
        'Unexpected equality for +1.0 and -1.0');

      { Double +0.0 vs -0.0 }
      PartsD.Lo := $00000000; PartsD.Hi := $00000000;
      Move(PartsD, PosZeroD, SizeOf(PosZeroD));
      PartsD.Lo := $00000000; PartsD.Hi := $80000000;
      Move(PartsD, NegZeroD, SizeOf(NegZeroD));

      HPos.Reset; HPos.AddDouble(PosZeroD);
      HNeg.Reset; HNeg.AddDouble(NegZeroD);
      Check(DigestEqual(HPos.GetDigest, HNeg.GetDigest),
        'Float Norm: Double -0.0 -> +0.0 identical digest',
        DigestToHex(HPos.GetDigest) + ' vs ' + DigestToHex(HNeg.GetDigest));

      { Fixed-point +0.0 vs -0.0 }
      HPos.Reset; HPos.AddFixedPoint(PosZeroD, 1000);
      HNeg.Reset; HNeg.AddFixedPoint(NegZeroD, 1000);
      Check(DigestEqual(HPos.GetDigest, HNeg.GetDigest),
        'Float Norm: FixedPoint -0.0 -> +0.0 identical digest',
        DigestToHex(HPos.GetDigest) + ' vs ' + DigestToHex(HNeg.GetDigest));

      { Canonical quiet NaN across distinct NaN payloads }
      BitsS := $7FC00001; Move(BitsS, NaN1S, SizeOf(NaN1S));
      BitsS := $FFC01234; Move(BitsS, NaN2S, SizeOf(NaN2S));
      HPos.Reset; HPos.AddSingle(NaN1S);
      HNeg.Reset; HNeg.AddSingle(NaN2S);
      Check(DigestEqual(HPos.GetDigest, HNeg.GetDigest),
        'Float Norm: Single NaN payload canonicalization',
        DigestToHex(HPos.GetDigest) + ' vs ' + DigestToHex(HNeg.GetDigest));

      PartsD.Lo := $00000001; PartsD.Hi := $7FF80000;
      Move(PartsD, NaN1D, SizeOf(NaN1D));
      PartsD.Lo := $00001234; PartsD.Hi := $FFF80000;
      Move(PartsD, NaN2D, SizeOf(NaN2D));
      HPos.Reset; HPos.AddDouble(NaN1D);
      HNeg.Reset; HNeg.AddDouble(NaN2D);
      Check(DigestEqual(HPos.GetDigest, HNeg.GetDigest),
        'Float Norm: Double NaN payload canonicalization',
        DigestToHex(HPos.GetDigest) + ' vs ' + DigestToHex(HNeg.GetDigest));
    finally
      HNeg.Free;
      HPos.Free;
    end;
  end;

  procedure TestRingBufferWraparound;
  var
    SmallBuf, FullBuf, SparseBuf: TDesyncRingBuffer;
    C, Got: TTickChecksum;
    I: Integer;
    AllOk: Boolean;
  begin
    { Small ring buffer wraparound (capacity 16, push 50 ticks: 0..49) }
    SmallBuf := TDesyncRingBuffer.Create(16);
    try
      for I := 0 to 49 do
      begin
        InitTickChecksum(C, I, Int64(I) * 50);
        C.RngHash := UInt64(I + 100);
        FinalizeTickChecksum(C);
        SmallBuf.Push(C);
      end;

      Check((SmallBuf.Count = 16) and SmallBuf.HasWrapped and
            (SmallBuf.OldestTick = 34) and (SmallBuf.LatestTick = 49),
        'RingBuffer(16): wraparound bounds (oldest=34, latest=49)',
        'Count=' + IntToStr(SmallBuf.Count) + ' Oldest=' +
        IntToStr(SmallBuf.OldestTick) + ' Latest=' + IntToStr(SmallBuf.LatestTick));

      Check((not SmallBuf.TryGetByTick(0, Got)) and
            (not SmallBuf.TryGetByTick(33, Got)),
        'RingBuffer(16): evicted ticks return False',
        'Evicted tick unexpectedly found');

      AllOk := True;
      for I := 34 to 49 do
      begin
        if (not SmallBuf.TryGetByTick(I, Got)) or
           (Got.Tick <> I) or (Got.RngHash <> UInt64(I + 100)) then
        begin
          AllOk := False;
          Break;
        end;
      end;
      Check(AllOk,
        'RingBuffer(16): all 16 retained ticks exact after 3x wrap',
        'Mismatch inside retained window 34..49');
    finally
      SmallBuf.Free;
    end;

    { Default 4096-tick ring buffer wraparound (push 4500 ticks: 0..4499) }
    FullBuf := TDesyncRingBuffer.Create;
    try
      Check(FullBuf.Capacity = cDefaultDesyncRingCapacity,
        'RingBuffer(default): capacity is 4096',
        'Got ' + IntToStr(FullBuf.Capacity));

      for I := 0 to 4499 do
      begin
        InitTickChecksum(C, I, Int64(I) * 33);
        C.UnitsHash := UInt64(I * 7 + 13);
        FinalizeTickChecksum(C);
        FullBuf.Push(C);
      end;

      Check((FullBuf.Count = 4096) and FullBuf.HasWrapped and
            (FullBuf.OldestTick = 404) and (FullBuf.LatestTick = 4499) and
            (not FullBuf.TryGetByTick(403, Got)) and
            FullBuf.TryGetByTick(404, Got) and (Got.UnitsHash = UInt64(404 * 7 + 13)) and
            FullBuf.TryGetByTick(2048, Got) and (Got.UnitsHash = UInt64(2048 * 7 + 13)) and
            FullBuf.TryGetByTick(4499, Got) and (Got.UnitsHash = UInt64(4499 * 7 + 13)),
        'RingBuffer(4096): full wraparound 4500 ticks (window 404..4499)',
        'Failed 4096 wraparound check');
    finally
      FullBuf.Free;
    end;

    { Sparse periodic ticks (0, 10, 20, ..., 290 in capacity 16 -> window 140..290) }
    SparseBuf := TDesyncRingBuffer.Create(16);
    try
      for I := 0 to 29 do
      begin
        InitTickChecksum(C, Int64(I) * 10, Int64(I) * 500);
        C.OrdersHash := UInt64(I + 500);
        FinalizeTickChecksum(C);
        SparseBuf.Push(C);
      end;
      Check((not SparseBuf.TryGetByTick(130, Got)) and
            (not SparseBuf.TryGetByTick(145, Got)) and
            SparseBuf.TryGetByTick(140, Got) and (Got.OrdersHash = 514) and
            SparseBuf.TryGetByTick(290, Got) and (Got.OrdersHash = 529),
        'RingBuffer(sparse): binary lookup for periodic ticks',
        'Sparse lookup failed');
    finally
      SparseBuf.Free;
    end;
  end;

  procedure SimulateTick(Inspector: TDesyncInspector; Tick: Int64;
    DivergeSubsystems: TDesyncSubsystems);
  var
    RngSeed: LongInt;
    UnitHP: Single;
    GoldAmt: Int64;
    BldProgress: Single;
    OrderParam: LongInt;
  begin
    RngSeed := LongInt(100000 + Tick * 17);
    UnitHP := 100.0 - (Tick mod 10) * 0.5;
    GoldAmt := 5000 + Tick * 10;
    BldProgress := 0.25 + (Tick mod 4) * 0.25;
    OrderParam := LongInt(Tick * 3);

    if dsRng in DivergeSubsystems then Inc(RngSeed);
    if dsUnits in DivergeSubsystems then UnitHP := UnitHP - 0.01;
    if dsResources in DivergeSubsystems then Inc(GoldAmt, 1);
    if dsBuildings in DivergeSubsystems then BldProgress := BldProgress + 0.05;
    if dsOrders in DivergeSubsystems then Inc(OrderParam, 1);

    Inspector.BeginTick(Tick, Tick * 50);
    Inspector.HashRngSeed(RngSeed, 1);
    Inspector.HashUnitState(101, 1, 128.5, 0.0, 256.25, UnitHP, 7);
    Inspector.HashPlayerResources(1, 2000, 1500, 1000, GoldAmt, 800, 600);
    Inspector.HashBuildingState(501, 1, 64.0, 64.0, 2500.0, BldProgress, 2);
    Inspector.HashOrderAction(3, 1, 101, 140.0, 260.0, OrderParam);
    Inspector.EndTick;
  end;

  procedure TestOOSSubsystemAttributionAndReports;
  var
    LocalInsp, RemoteInsp: TDesyncInspector;
    Meta: TDesyncSessionMetadata;
    T: Integer;
    RC, Decoded: TTickChecksum;
    CmpRes, CmpRes65, CmpRes60, CmpFuture, CmpEvicted: TDesyncComparisonResult;
    Wire: TTickChecksumWireBytes;
    TextRep, JsonRep: string;
    SubCase: TDesyncSubsystem;
    SubInspL, SubInspR: TDesyncInspector;
    WireOk: Boolean;
  begin
    { 1) Verify exact single-subsystem attribution for every subsystem }
    for SubCase := dsRng to dsOrders do
    begin
      SubInspL := TDesyncInspector.Create(64);
      SubInspR := TDesyncInspector.Create(64);
      try
        SimulateTick(SubInspL, 10, []);
        SimulateTick(SubInspR, 10, [SubCase]);
        SubInspR.RingBuffer.TryGetByTick(10, RC);
        CmpRes := SubInspL.ComparePeerTick(2, 'Peer2', RC);
        Check((CmpRes.Status = dcsDesynced) and
              (CmpRes.FirstDivergentTick = 10) and
              (CmpRes.DivergentSubsystems = [SubCase, dsCombined]),
          'OOS Attribution: single subsystem [' + DesyncSubsystemName(SubCase) + ']',
          'Got ' + DesyncSubsystemsToString(CmpRes.DivergentSubsystems));
      finally
        SubInspR.Free;
        SubInspL.Free;
      end;
    end;

    { 2) Out-of-order first divergent tick pinpointing + multi-subsystem + reports }
    LocalInsp := TDesyncInspector.Create(64);
    RemoteInsp := TDesyncInspector.Create(64);
    try
      Meta := DefaultDesyncSessionMetadata;
      Meta.SessionId := 'lan-match-42';
      Meta.MapName := 'Ukraine "Steppe"\East';
      Meta.GameMode := 'LAN';
      Meta.LocalPeerId := 1;
      Meta.LocalPeerName := 'HostPlayer';
      Meta.ScriptChecksum := 'A1B2C3D4E5F6';
      Meta.InitialRandomSeed := 987654;
      LocalInsp.SetSessionMetadata(Meta);

      for T := 0 to 79 do
      begin
        SimulateTick(LocalInsp, T, []);
        if T < 60 then
          SimulateTick(RemoteInsp, T, [])
        else if T = 60 then
          SimulateTick(RemoteInsp, T, [dsUnits, dsResources])
        else
          SimulateTick(RemoteInsp, T, [dsUnits, dsResources, dsOrders]);
      end;

      { Ticks 55..59 match }
      for T := 55 to 59 do
      begin
        RemoteInsp.RingBuffer.TryGetByTick(T, RC);
        CmpRes := LocalInsp.ComparePeerTick(2, 'Client"Two"', RC);
        Check(CmpRes.Status = dcsMatch,
          'Lockstep Match: tick ' + IntToStr(T),
          'Unexpected status ' + DesyncCompareStatusToString(CmpRes.Status));
      end;

      { Deliver tick 65 BEFORE tick 60 -> tick 60 must supersede as FirstDivergentTick }
      RemoteInsp.RingBuffer.TryGetByTick(65, RC);
      CmpRes65 := LocalInsp.ComparePeerTick(2, 'Client"Two"', RC);
      RemoteInsp.RingBuffer.TryGetByTick(60, RC);
      CmpRes60 := LocalInsp.ComparePeerTick(2, 'Client"Two"', RC);

      Check((CmpRes65.Status = dcsDesynced) and CmpRes65.IsFirstDivergence and
            (CmpRes65.FirstDivergentTick = 65) and
            (CmpRes60.Status = dcsDesynced) and CmpRes60.IsFirstDivergence and
            (CmpRes60.FirstDivergentTick = 60) and
            (LocalInsp.FirstDivergentTick = 60) and
            (LocalInsp.FirstDivergentSubsystems = [dsUnits, dsResources, dsCombined]) and
            (LocalInsp.FirstDesyncEvent.HasLastMatchingTick) and
            (LocalInsp.FirstDesyncEvent.LastMatchingTick = 59),
        'OOS Pinpointing: out-of-order rewind to exact tick 60 (Units+Resources)',
        'FirstTick=' + IntToStr(LocalInsp.FirstDivergentTick) +
        ' Subs=' + DesyncSubsystemsToString(LocalInsp.FirstDivergentSubsystems));

      { Future tick and evicted tick statuses }
      InitTickChecksum(RC, 999, 0);
      FinalizeTickChecksum(RC);
      CmpFuture := LocalInsp.ComparePeerTick(2, 'Client"Two"', RC);
      Check(CmpFuture.Status = dcsTickInFuture,
        'OOS Status: future tick returns dcsTickInFuture',
        'Got ' + DesyncCompareStatusToString(CmpFuture.Status));

      InitTickChecksum(RC, 5, 0);
      FinalizeTickChecksum(RC);
      CmpEvicted := LocalInsp.ComparePeerTick(2, 'Client"Two"', RC);
      Check(CmpEvicted.Status = dcsTickNotFound,
        'OOS Status: evicted tick returns dcsTickNotFound',
        'Got ' + DesyncCompareStatusToString(CmpEvicted.Status));

      { Wire serialization round-trip }
      LocalInsp.RingBuffer.TryGetByTick(60, RC);
      WireOk := (SerializeTickChecksum(RC, Wire) = cDesyncWirePacketSize) and
                DeserializeTickChecksum(Wire, SizeOf(Wire), Decoded) and
                (Decoded.Tick = RC.Tick) and
                (Decoded.SimTimeMs = RC.SimTimeMs) and
                (Decoded.RngHash = RC.RngHash) and
                (Decoded.UnitsHash = RC.UnitsHash) and
                (Decoded.ResourcesHash = RC.ResourcesHash) and
                (Decoded.BuildingsHash = RC.BuildingsHash) and
                (Decoded.OrdersHash = RC.OrdersHash) and
                (Decoded.CombinedHash = RC.CombinedHash) and
                (Decoded.CombinedCRC32 = RC.CombinedCRC32) and
                (Decoded.PopulatedMask = RC.PopulatedMask);
      Wire[0] := $00; { corrupt magic }
      WireOk := WireOk and (not DeserializeTickChecksum(Wire, SizeOf(Wire), Decoded));
      Check(WireOk,
        'Wire Packet: 96-byte serialize/deserialize round-trip + magic check',
        'Wire serialization mismatch');

      { Text & JSON report export }
      TextRep := LocalInsp.ExportDesyncReport(drfText, 4);
      JsonRep := LocalInsp.ExportDesyncReport(drfJSON, 4);

      Check((Pos('DESYNC DETECTED', TextRep) > 0) and
            (Pos('First Divergent Tick : 60', TextRep) > 0) and
            (Pos('Units, Resources, Combined', TextRep) > 0) and
            (Pos('Last Matching Tick   : 59', TextRep) > 0),
        'Report Export: structured text report contents',
        'Missing expected fields in text report');

      Check((Pos('"status": "desynced"', JsonRep) > 0) and
            (Pos('"first_divergent_tick": 60', JsonRep) > 0) and
            (Pos('"divergent_subsystems": ["Units", "Resources", "Combined"]', JsonRep) > 0) and
            (Pos('Ukraine \"Steppe\"\\East', JsonRep) > 0) and
            (Pos('Client\"Two\"', JsonRep) > 0) and
            (Pos('"local_history_context": [', JsonRep) > 0),
        'Report Export: structured JSON report + RFC 8259 escaping',
        'Missing expected fields or escaping in JSON report');
    finally
      RemoteInsp.Free;
      LocalInsp.Free;
    end;
  end;

var
  I: Integer;
begin
  PassedCount := 0;
  FailedCount := 0;
  Log := TStringList.Create;
  try
    Log.Add('=== XDesyncInspector Self-Test (' + cDesyncDefaultEngineBuild + ') ===');
    TestKnownAnswerVectors;
    TestIncrementalDeterminism;
    TestFloatNormalization;
    TestRingBufferWraparound;
    TestOOSSubsystemAttributionAndReports;
    Log.Add('=== Summary: ' + IntToStr(PassedCount) + ' passed, ' +
            IntToStr(FailedCount) + ' failed ===');

    SummaryReport := '';
    for I := 0 to Log.Count - 1 do
    begin
      if I > 0 then
        SummaryReport := SummaryReport + #13#10;
      SummaryReport := SummaryReport + Log[I];
    end;
    Result := (FailedCount = 0);
  finally
    Log.Free;
  end;
end;

end.
