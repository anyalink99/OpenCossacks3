unit OSWPersistentClasses;
{$I oc3.inc}

{ Persistence base classes of the engine (object/list streaming). Ported from this repository's decomp/ recovery
  (port/decl layout, decomp/source routine bodies) and the disassembly of the game binary (image base $400000).
  Field layout of TPersistentObjectList (win32): vmt 00, interface 04, FList 08, FCount 0C, FCapacity 10,
  FGrowthDelta 14, FOwnsItems 18.
  Every routine body lives under its Sub_<VA8> name; readable names are thin wrappers (virtual ones dispatch
  through the VMT exactly as the game's virtual slots do). }

interface

uses Classes, SysUtils;

type
  TVirtualReader = class(TObject)
  private
    FStream: TStream;                                              { 04 }
  public
    constructor Create(AStream: TStream); virtual;                 { 0x89D694 }
    procedure Sub_0089D6B8;                                        { read type error }
    procedure ReadTypeError;
    procedure Read(var Buf; Count: Longint); virtual; abstract;
    function NextValue: TValueType; virtual; abstract;
    function ReadInteger: Integer; virtual; abstract;
    function ReadBoolean: Boolean; virtual; abstract;
    function ReadString: AnsiString; virtual; abstract;
    function ReadFloat: Extended; virtual; abstract;
    procedure ReadListBegin; virtual; abstract;
    procedure ReadListEnd; virtual; abstract;
    function EndOfList: Boolean; virtual; abstract;
    property Stream: TStream read FStream;
  end;

  TVirtualWriter = class(TObject)
  private
    FStream: TStream;                                              { 04 }
  public
    constructor Create(AStream: TStream); virtual;                 { 0x89D718 }
    procedure Write(const Buf; Count: Longint); virtual; abstract;
    procedure WriteInteger(Value: Integer); virtual; abstract;
    procedure WriteBoolean(Value: Boolean); virtual; abstract;
    procedure WriteString(const Value: AnsiString); virtual; abstract;
    procedure WriteFloat(const Value: Extended); virtual; abstract;
    procedure WriteListBegin; virtual; abstract;
    procedure WriteListEnd; virtual; abstract;
    property Stream: TStream read FStream;
  end;

  TVirtualReaderClass = class of TVirtualReader;
  TVirtualWriterClass = class of TVirtualWriter;

  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPersistentObject = class(TPersistent, IPersistentObject)
  protected
    function QueryInterface({$IFDEF FPC}constref{$ELSE}const{$ENDIF} IID: TGUID; out Obj): HResult; stdcall; { 0x89D944 }
    function _AddRef: Integer; stdcall;                             { 0x89D96C }
    function _Release: Integer; stdcall;                            { 0x89D978 }
  public
    constructor Create; virtual;                                    { 0x89D73C }
    destructor Destroy; override;                                   { 0x89D774 }
    procedure Assign(Source: TPersistent); override;                { 0x89D79C }
    function CreateClone: TPersistentObject; virtual;               { 0x89D82C }
    class function FileSignature: AnsiString; virtual;              { 0x89D84C }
    class function FileVirtualWriter: TVirtualWriterClass; virtual; { 0x89D858 }
    class function FileVirtualReader: TVirtualReaderClass; virtual; { 0x89D860 }
    procedure WriteToFiler(Writer: TVirtualWriter); virtual;        { 0x89D868 }
    procedure ReadFromFiler(Reader: TVirtualReader); virtual;       { 0x89D86C }
    procedure Sub_0089D870(ArchiveVersion: Integer);                { raise unknown archive version }
    procedure RaiseFilerException(ArchiveVersion: Integer);
    procedure SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass = nil); virtual;        { 0x89D984 }
    procedure LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass = nil); virtual;      { 0x89DA50 }
    procedure SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass = nil); virtual;   { 0x89DB78 }
    procedure LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass = nil); virtual; { 0x89DBE0 }
    function SaveToString(WriterClass: TVirtualWriterClass = nil): AnsiString; virtual;              { 0x89DC48 }
    procedure LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass = nil); virtual; { 0x89DCB4 }
  end;

  TPersistentObjectClass = class of TPersistentObject;

  TPointerObjectList = array[0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;
  TObjectListSortCompare = function(Item1, Item2: TObject): Integer;

  TPersistentObjectList = class(TPersistentObject)
  public { f3: the original reached these fields from other units (XGroup) }
    FList: PPointerObjectList;                                     { 08 }
    FCount: Integer;                                               { 0C }
    FCapacity: Integer;                                            { 10 }
    FGrowthDelta: Integer;                                         { 14 }
    FOwnsItems: Boolean;                                           { 18 }
  public
    constructor Create; override;                                   { 0x89DD0C }
    destructor Destroy; override;                                   { 0x89DD4C }
    procedure Assign(Source: TPersistent); override;                { 0x89E1D0 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;       { 0x89E228 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;      { 0x89E544 }
    procedure Error; virtual;                                       { 0x89DEDC }
    procedure AfterObjectCreatedByReader(Sender: TObject); virtual; { 0x89E554 }
    procedure Clear; virtual;                                       { 0x89DE2C }
    procedure Clean; virtual;                                       { 0x89E1A0 }

    function Sub_0089DD90(Item: TObject): Integer;                  { Add }
    procedure Sub_0089DDBC(NbVals: Cardinal);                       { AddNils }
    function Sub_0089DDF4(ObjectList: TPersistentObjectList): Integer; { AddObjects }
    procedure Sub_0089DE2C;                                         { Clear body }
    procedure Sub_0089DE54(Index: Integer);                         { Delete }
    procedure Sub_0089DE84(Index: Integer; NbVals: Cardinal);       { DeleteItems }
    procedure Sub_0089DEC0(Index1, Index2: Integer);                { Exchange }
    function Sub_0089DED4: TObject;                                 { First }
    procedure Sub_0089DEDC;                                         { Error body }
    function Sub_0089DF30(Index: Integer): TObject;                 { Get }
    function Sub_0089DF38(Item: TObject): Integer;                  { IndexOf }
    procedure Sub_0089DF80(Index: Integer; Item: TObject);          { Insert }
    function Sub_0089DFCC: TObject;                                 { Last }
    procedure Sub_0089DFD8(CurIndex, NewIndex: Integer);            { Move }
    procedure Sub_0089E030(Index: Integer; Item: TObject);          { Put }
    function Sub_0089E038(Item: TObject): Integer;                  { Remove }
    procedure Sub_0089E058;                                         { Pack }
    procedure Sub_0089E0C8(Value: Integer);                         { SetCapacity }
    procedure Sub_0089E0F0(Value: Integer);                         { SetCount }
    procedure Sub_0089E128(Index: Integer);                         { DeleteAndFree }
    function Sub_0089E150(Item: TObject): Integer;                  { RemoveAndFree }
    procedure Sub_0089E17C;                                         { DoClean: free items }
    procedure Sub_0089E1A0;                                         { Clean body }
    procedure Sub_0089E1B4;                                         { CleanFree }
    procedure Sub_0089E390(Reader: TVirtualReader; AfterSenderObjectCreated: TNotifyEvent); { ReadFromFilerWithEvent }
    procedure Sub_0089E554(Sender: TObject);                        { AfterObjectCreatedByReader body }
    procedure Sub_0089E558(Item: TObject);                          { Push }
    function Sub_0089E560: TObject;                                 { Pop }
    procedure Sub_0089E600(Compare: TObjectListSortCompare);        { Sort }

    function Add(Item: TObject): Integer; inline;
    procedure AddNils(NbVals: Cardinal); inline;
    function AddObjects(ObjectList: TPersistentObjectList): Integer; inline;
    procedure Delete(Index: Integer); inline;
    procedure DeleteItems(Index: Integer; NbVals: Cardinal); inline;
    procedure Exchange(Index1, Index2: Integer); inline;
    function First: TObject; inline;
    function Get(Index: Integer): TObject; inline;
    function IndexOf(Item: TObject): Integer; inline;
    procedure Insert(Index: Integer; Item: TObject); inline;
    function Last: TObject; inline;
    procedure MoveItem(CurIndex, NewIndex: Integer); inline;
    procedure Put(Index: Integer; Item: TObject); inline;
    function Remove(Item: TObject): Integer; inline;
    procedure Pack; inline;
    procedure SetCapacity(Value: Integer); inline;
    procedure SetCount(Value: Integer); inline;
    procedure DeleteAndFree(Index: Integer); inline;
    function RemoveAndFree(Item: TObject): Integer; inline;
    procedure DoClean; inline;
    procedure CleanFree; inline;
    procedure CleanAndDestroy; inline;
    procedure ReadFromFilerWithEvent(Reader: TVirtualReader; AfterSenderObjectCreated: TNotifyEvent); inline;
    procedure Push(Item: TObject); inline;
    function Pop: TObject; inline;
    procedure Sort(Compare: TObjectListSortCompare); inline;

    property Count: Integer read FCount write Sub_0089E0F0;
    property Capacity: Integer read FCapacity write Sub_0089E0C8;
    property GrowthDelta: Integer read FGrowthDelta write FGrowthDelta;
    property OwnsItems: Boolean read FOwnsItems write FOwnsItems;
    property List: PPointerObjectList read FList;
    property Items[Index: Integer]: TObject read Sub_0089DF30 write Sub_0089E030; default;
  end;

  TBinaryReader = class(TVirtualReader)
  private
    function Sub_0089E624: TValueType;                              { ReadValue }
  public
    procedure Read(var Buf; Count: Longint); override;              { 0x89E618 }
    function NextValue: TValueType; override;                       { 0x89E63C }
    function ReadInteger: Integer; override;                        { 0x89E674 }
    function ReadBoolean: Boolean; override;                        { 0x89E6E8 }
    function ReadString: AnsiString; override;                      { 0x89E710 }
    function Sub_0089E7E0(VType: TValueType): WideString;           { ReadWideString }
    function ReadFloat: Extended; override;                         { 0x89E8AC }
    procedure ReadListBegin; override;                              { 0x89E8DC }
    procedure ReadListEnd; override;                                { 0x89E8F4 }
    function EndOfList: Boolean; override;                          { 0x89E90C }
  end;

  TBinaryWriter = class(TVirtualWriter)
  public
    procedure Write(const Buf; Count: Longint); override;           { 0x89E920 }
    procedure WriteInteger(Value: Integer); override;               { 0x89E92C }
    procedure WriteBoolean(Value: Boolean); override;               { 0x89E988 }
    procedure WriteString(const Value: AnsiString); override;       { 0x89E9A0 }
    procedure WriteFloat(const Value: Extended); override;          { 0x89EA1C }
    procedure WriteListBegin; override;                             { 0x89EA50 }
    procedure WriteListEnd; override;                               { 0x89EA64 }
  end;

  EFilerException = class(Exception);
  EInvalidFileSignature = class(Exception);

  { On-disk value records (packed, sizes 5 and 11 as in the game files). }
  TBinaryIntegerBuffer = packed record
    Kind: Byte;
    Value: Integer;
  end;
  TBinaryFloatBuffer = packed record
    Kind: Byte;
    Value: Extended;  // PORT: 10-byte x87 Extended on win32; on win64 (Extended = Double) the 11-byte format is not kept
  end;

const
  cListBegin: Byte = 1;   { vaList, 0x8FB458 }
  cListEnd: Byte = 0;     { vaNull, 0x8FB45C }

procedure Sub_0089D4AC(AClass: TClass; ArchiveVersion: Integer);  { RaiseFilerException(class) }
procedure RaiseFilerException(AClass: TClass; ArchiveVersion: Integer); inline;
function Sub_0089D580(const S: AnsiString): WideString;            { UTF-8 to WideString }
procedure Sub_0089E57C(List: PPointerObjectList; L, R: Integer; Compare: TObjectListSortCompare); { QuickSort }

implementation

{$R-}{$Q-}

uses OSWApplicationFileIO;

resourcestring
  cInvalidFileSignature = 'Invalid file signature';               { 0x89D48C }
  cUnknownArchiveVersion = ': unknown archive version ';         { 0x89D494 }
  cBrokenObjectListArchive = 'Broken ObjectList archive';        { 0x89D49C }
  cListIndexError = 'Invalid list index';                        { 0x89D4A4 }

const
  { 0x8FB31C: number of trailing bytes per UTF-8 lead byte }
  UTF8Trails: array[Byte] of Byte = (
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5
  );
  { 0x8FB41C }
  UTF8Offsets: array[0..5] of Cardinal = (0, $3080, $E2080, $3C82080, $FA082080, $82082080);
  UTF8BMP = $FFFF;              { 0x8FB434 }
  UTF8Maximum = $7FFFFFFF;      { 0x8FB438 }
  UTF8Replacement = $FFFD;      { 0x8FB43C }
  UTF8Shift = 10;               { 0x8FB440 }
  UTF8Base = $10000;            { 0x8FB444 }
  UTF8Mask = $3FF;              { 0x8FB448 }
  UTF8High = $D800;             { 0x8FB44C }
  UTF8Low = $DC00;              { 0x8FB450 }
  { 0x8FB454: value-type bytes written for False/True }
  cBooleanValues: array[0..1] of Byte = (8, 9);

{ 0x89D4AC }
procedure Sub_0089D4AC(AClass: TClass; ArchiveVersion: Integer);
begin
  raise EFilerException.Create(AClass.ClassName + cUnknownArchiveVersion + IntToStr(ArchiveVersion));
end;

procedure RaiseFilerException(AClass: TClass; ArchiveVersion: Integer);
begin
  Sub_0089D4AC(AClass, ArchiveVersion);
end;

{ 0x89D580 }
function Sub_0089D580(const S: AnsiString): WideString;
var
  SLength, L, T, J: Cardinal;
  Ch: Cardinal;
  ExtraBytesToWrite: Word;
  P: PAnsiChar;
  D: PWideChar;
begin
  SLength := Length(S);
  if SLength = 0 then
  begin
    Result := '';
    Exit;
  end;
  SetLength(Result, SLength);
  P := PAnsiChar(S);
  D := PWideChar(Result);
  L := 1;
  T := 1;
  while L <= SLength do
  begin
    Ch := 0;
    ExtraBytesToWrite := UTF8Trails[Ord(P[L - 1])];
    for J := ExtraBytesToWrite downto 1 do
    begin
      Ch := Ch + Ord(P[L - 1]);
      Inc(L);
      Ch := Ch shl 6;
    end;
    Ch := Ch + Ord(P[L - 1]);
    Inc(L);
    Ch := Ch - UTF8Offsets[ExtraBytesToWrite];
    if Ch <= UTF8BMP then
    begin
      D[T - 1] := WideChar(Word(Ch));
      Inc(T);
    end
    else if Ch > UTF8Maximum then
    begin
      D[T - 1] := WideChar(Word(UTF8Replacement));
      Inc(T);
    end
    else
    begin
      Ch := Ch - UTF8Base;
      D[T - 1] := WideChar(Word(Word(Ch shr UTF8Shift) + UTF8High));
      Inc(T);
      D[T - 1] := WideChar(Word((Word(Ch) and UTF8Mask) + UTF8Low));
      Inc(T);
    end;
  end;
  SetLength(Result, T - 1);
end;

{ TVirtualReader }

{ 0x89D694 }
constructor TVirtualReader.Create(AStream: TStream);
begin
  FStream := AStream;
end;

{ 0x89D6B8 }
procedure TVirtualReader.Sub_0089D6B8;
begin
  raise EReadError.CreateFmt('%s, read type error', [ClassName]);
end;

procedure TVirtualReader.ReadTypeError;
begin
  Sub_0089D6B8;
end;

{ TVirtualWriter }

{ 0x89D718 }
constructor TVirtualWriter.Create(AStream: TStream);
begin
  FStream := AStream;
end;

{ TPersistentObject }

{ 0x89D73C }
constructor TPersistentObject.Create;
begin
  inherited Create;
end;

{ 0x89D774 }
destructor TPersistentObject.Destroy;
begin
  inherited Destroy;
end;

{ 0x89D79C. PORT: the game copies through a TStringStream; a TMemoryStream is used so the binary image is never
  passed through a code page conversion (same bytes, same result). }
procedure TPersistentObject.Assign(Source: TPersistent);
var
  Stream: TMemoryStream;
begin
  if Source.ClassType = ClassType then
  begin
    Stream := TMemoryStream.Create;
    try
      TPersistentObject(Source).SaveToStream(Stream);
      Stream.Position := 0;
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end
  else
    inherited Assign(Source);
end;

{ 0x89D82C }
function TPersistentObject.CreateClone: TPersistentObject;
begin
  Result := TPersistentObjectClass(ClassType).Create;
  Result.Assign(Self);
end;

{ 0x89D84C }
class function TPersistentObject.FileSignature: AnsiString;
begin
  Result := '';
end;

{ 0x89D858 }
class function TPersistentObject.FileVirtualWriter: TVirtualWriterClass;
begin
  Result := TBinaryWriter;
end;

{ 0x89D860 }
class function TPersistentObject.FileVirtualReader: TVirtualReaderClass;
begin
  Result := TBinaryReader;
end;

{ 0x89D868 }
procedure TPersistentObject.WriteToFiler(Writer: TVirtualWriter);
begin
end;

{ 0x89D86C }
procedure TPersistentObject.ReadFromFiler(Reader: TVirtualReader);
begin
end;

{ 0x89D870 }
procedure TPersistentObject.Sub_0089D870(ArchiveVersion: Integer);
begin
  raise EFilerException.Create(ClassName + cUnknownArchiveVersion + IntToStr(ArchiveVersion));
end;

procedure TPersistentObject.RaiseFilerException(ArchiveVersion: Integer);
begin
  Sub_0089D870(ArchiveVersion);
end;

{ 0x89D944 }
function TPersistentObject.QueryInterface({$IFDEF FPC}constref{$ELSE}const{$ENDIF} IID: TGUID; out Obj): HResult; stdcall;
begin
  if GetInterface(IID, Obj) then
    Result := 0
  else
    Result := HResult($80004002);
end;

{ 0x89D96C }
function TPersistentObject._AddRef: Integer; stdcall;
begin
  Result := 1;
end;

{ 0x89D978 }
function TPersistentObject._Release: Integer; stdcall;
begin
  Result := 0;
end;

{ 0x89D984 }
procedure TPersistentObject.SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass);
var
  Signature: AnsiString;
  Writer: TVirtualWriter;
begin
  if WriterClass = nil then
    WriterClass := TBinaryWriter;
  Writer := WriterClass.Create(Stream);
  try
    if FileSignature <> '' then
    begin
      Signature := FileSignature;
      Writer.Write(Signature[1], Length(Signature));
    end;
    WriteToFiler(Writer);
  finally
    Writer.Free;
  end;
end;

{ 0x89DA50 }
procedure TPersistentObject.LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass);
var
  Signature: AnsiString;
  Reader: TVirtualReader;
begin
  if ReaderClass = nil then
    ReaderClass := TBinaryReader;
  Reader := ReaderClass.Create(Stream);
  try
    if FileSignature <> '' then
    begin
      SetLength(Signature, Length(FileSignature));
      Reader.Read(Signature[1], Length(FileSignature));
      if Signature <> FileSignature then
        raise EInvalidFileSignature.Create(cInvalidFileSignature);
    end;
    ReadFromFiler(Reader);
  finally
    Reader.Free;
  end;
end;

{ 0x89DB78 }
procedure TPersistentObject.SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass);
var
  Stream: TStream;
begin
  if WriterClass = nil then
    WriterClass := FileVirtualWriter;
  Stream := Sub_004C32FC(FileName, $FFFF, False);
  try
    SaveToStream(Stream, WriterClass);
  finally
    Stream.Free;
  end;
end;

{ 0x89DBE0 }
procedure TPersistentObject.LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass);
var
  Stream: TStream;
begin
  if ReaderClass = nil then
    ReaderClass := FileVirtualReader;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    LoadFromStream(Stream, ReaderClass);
  finally
    Stream.Free;
  end;
end;

{ 0x89DC48. PORT: TMemoryStream instead of TStringStream (no code page conversion of the bytes). }
function TPersistentObject.SaveToString(WriterClass: TVirtualWriterClass): AnsiString;
var
  Stream: TMemoryStream;
begin
  Stream := TMemoryStream.Create;
  try
    SaveToStream(Stream, WriterClass);
    SetString(Result, PAnsiChar(Stream.Memory), Stream.Size);
  finally
    Stream.Free;
  end;
end;

{ 0x89DCB4. PORT: TMemoryStream instead of TStringStream (no code page conversion of the bytes). }
procedure TPersistentObject.LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass);
var
  Stream: TMemoryStream;
begin
  Stream := TMemoryStream.Create;
  try
    if Length(Data) > 0 then
      Stream.WriteBuffer(Data[1], Length(Data));
    Stream.Position := 0;
    LoadFromStream(Stream, ReaderClass);
  finally
    Stream.Free;
  end;
end;

{ TPersistentObjectList }

{ 0x89DD0C }
constructor TPersistentObjectList.Create;
begin
  FOwnsItems := True;
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x89DD4C: the items are not freed here (even with OwnsItems) — as in the game. }
destructor TPersistentObjectList.Destroy;
begin
  if (Self <> nil) and (FList <> nil) then
  begin
    Sub_0089E0F0(0);
    Sub_0089E0C8(0);
  end;
  inherited Destroy;
end;

{ 0x89DD90 }
function TPersistentObjectList.Sub_0089DD90(Item: TObject): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    Sub_0089E0C8(FCapacity + FGrowthDelta);
  FList^[Result] := Item;
  Inc(FCount);
end;

{ 0x89DDBC }
procedure TPersistentObjectList.Sub_0089DDBC(NbVals: Cardinal);
begin
  if Integer(NbVals) + FCount > FCapacity then
    Sub_0089E0C8(Integer(NbVals) + FCount);
  FillChar(FList^[FCount], Integer(NbVals) * SizeOf(TObject), 0);
  FCount := FCount + Integer(NbVals);
end;

{ 0x89DDF4 }
function TPersistentObjectList.Sub_0089DDF4(ObjectList: TPersistentObjectList): Integer;
begin
  if ObjectList <> nil then
  begin
    Result := FCount;
    Sub_0089E0F0(ObjectList.FCount + Result);
    System.Move(ObjectList.FList^[0], FList^[Result], ObjectList.FCount * SizeOf(TObject));
  end
  else
    Result := 0;
end;

{ 0x89DE2C }
procedure TPersistentObjectList.Sub_0089DE2C;
begin
  if (Self <> nil) and (FList <> nil) then
  begin
    Sub_0089E0F0(0);
    if FOwnsItems then
      Sub_0089E0C8(0);
  end;
end;

procedure TPersistentObjectList.Clear;
begin
  Sub_0089DE2C;
end;

{ 0x89DE54 }
procedure TPersistentObjectList.Sub_0089DE54(Index: Integer);
begin
  Dec(FCount);
  if Index < FCount then
    System.Move(FList^[Index + 1], FList^[Index], (FCount - Index) * SizeOf(TObject));
end;

{ 0x89DE84 }
procedure TPersistentObjectList.Sub_0089DE84(Index: Integer; NbVals: Cardinal);
begin
  if NbVals > 0 then
  begin
    if Index + Integer(NbVals) < FCount then
      System.Move(FList^[Index + Integer(NbVals)], FList^[Index],
        (FCount - Index - Integer(NbVals)) * SizeOf(TObject));
    Dec(FCount, NbVals);
  end;
end;

{ 0x89DEC0 }
procedure TPersistentObjectList.Sub_0089DEC0(Index1, Index2: Integer);
var
  Item: TObject;
  LocList: PPointerObjectList;
begin
  LocList := FList;
  Item := LocList^[Index1];
  LocList^[Index1] := LocList^[Index2];
  LocList^[Index2] := Item;
end;

{ 0x89DED4 }
function TPersistentObjectList.Sub_0089DED4: TObject;
begin
  Result := FList^[0];
end;

{ 0x89DEDC }
procedure TPersistentObjectList.Sub_0089DEDC;
begin
  raise EListError.Create(cListIndexError);
end;

procedure TPersistentObjectList.Error;
begin
  Sub_0089DEDC;
end;

{ 0x89DF30 }
function TPersistentObjectList.Sub_0089DF30(Index: Integer): TObject;
begin
  Result := FList^[Index];
end;

{ 0x89DF38 (repne scasd in the game) }
function TPersistentObjectList.Sub_0089DF38(Item: TObject): Integer;
var
  I: Integer;
begin
  if FCount <= 0 then
    Result := -1
  else
  begin
    Result := -1;
    for I := 0 to FCount - 1 do
      if FList^[I] = Item then
      begin
        Result := I;
        Break;
      end;
  end;
end;

{ 0x89DF80 }
procedure TPersistentObjectList.Sub_0089DF80(Index: Integer; Item: TObject);
begin
  if FCapacity = FCount then
    Sub_0089E0C8(FCapacity + FGrowthDelta);
  if Index < FCount then
    System.Move(FList^[Index], FList^[Index + 1], (FCount - Index) * SizeOf(TObject));
  FList^[Index] := Item;
  Inc(FCount);
end;

{ 0x89DFCC }
function TPersistentObjectList.Sub_0089DFCC: TObject;
begin
  Result := FList^[FCount - 1];
end;

{ 0x89DFD8 }
procedure TPersistentObjectList.Sub_0089DFD8(CurIndex, NewIndex: Integer);
var
  Item: TObject;
begin
  if CurIndex <> NewIndex then
  begin
    Item := FList^[CurIndex];
    if CurIndex < NewIndex then
      System.Move(FList^[CurIndex + 1], FList^[CurIndex], (NewIndex - CurIndex) * SizeOf(TObject))
    else
      System.Move(FList^[NewIndex], FList^[NewIndex + 1], (CurIndex - NewIndex) * SizeOf(TObject));
    FList^[NewIndex] := Item;
  end;
end;

{ 0x89E030 }
procedure TPersistentObjectList.Sub_0089E030(Index: Integer; Item: TObject);
begin
  FList^[Index] := Item;
end;

{ 0x89E038 }
function TPersistentObjectList.Sub_0089E038(Item: TObject): Integer;
begin
  Result := Sub_0089DF38(Item);
  if Result >= 0 then
    Sub_0089DE54(Result);
end;

{ 0x89E058 }
procedure TPersistentObjectList.Sub_0089E058;
var
  I, J, K: Integer;
  P: PPointerObjectList;
  PDest: ^TObject;
begin
  P := FList;
  J := FCount - 1;
  while (J >= 0) and (P^[J] = nil) do
    Dec(J);
  for I := 0 to J do
  begin
    if P^[I] = nil then
    begin
      PDest := @P^[I];
      for K := I + 1 to J do
      begin
        if P^[K] <> nil then
        begin
          PDest^ := P^[K];
          Inc(PDest);
        end;
      end;
      Sub_0089E0F0((PtrUInt(PDest) - PtrUInt(P)) div SizeOf(TObject));
      Exit;
    end;
  end;
  Sub_0089E0F0(J + 1);
end;

{ 0x89E0C8 }
procedure TPersistentObjectList.Sub_0089E0C8(Value: Integer);
begin
  if Value <> FCapacity then
  begin
    if Value < FCount then
      FCount := Value;
    ReallocMem(FList, Value * SizeOf(TObject));
    FCapacity := Value;
  end;
end;

{ 0x89E0F0 }
procedure TPersistentObjectList.Sub_0089E0F0(Value: Integer);
begin
  if Value > FCapacity then
    Sub_0089E0C8(Value);
  if Value > FCount then
    FillChar(FList^[FCount], (Value - FCount) * SizeOf(TObject), 0);
  FCount := Value;
end;

{ 0x89E128 }
procedure TPersistentObjectList.Sub_0089E128(Index: Integer);
var
  Item: TObject;
begin
  Item := Sub_0089DF30(Index);
  Sub_0089DE54(Index);
  Item.Free;
end;

{ 0x89E150 }
function TPersistentObjectList.Sub_0089E150(Item: TObject): Integer;
begin
  Result := Sub_0089DF38(Item);
  if Result >= 0 then
  begin
    Sub_0089DE54(Result);
    Item.Free;
  end;
end;

{ 0x89E17C }
procedure TPersistentObjectList.Sub_0089E17C;
var
  I: Integer;
begin
  I := FCount - 1;
  while I >= 0 do
  begin
    if I < FCount then
      FList^[I].Free;
    Dec(I);
  end;
end;

{ 0x89E1A0 }
procedure TPersistentObjectList.Sub_0089E1A0;
begin
  Sub_0089E17C;
  Clear;
end;

procedure TPersistentObjectList.Clean;
begin
  Sub_0089E1A0;
end;

{ 0x89E1B4 }
procedure TPersistentObjectList.Sub_0089E1B4;
begin
  if Self <> nil then
  begin
    Clean;
    Destroy;
  end;
end;

{ 0x89E1D0: exact class match only (descendants go through the stream copy of TPersistentObject.Assign). }
procedure TPersistentObjectList.Assign(Source: TPersistent);
var
  Src: TPersistentObjectList;
begin
  if Source.ClassType = TPersistentObjectList then
  begin
    Src := TPersistentObjectList(Source);
    FOwnsItems := Src.FOwnsItems;
    FGrowthDelta := Src.FGrowthDelta;
    Sub_0089E0C8(Src.FCapacity);
    Sub_0089E0F0(Src.FCount);
    System.Move(Src.FList^, FList^, FCount * SizeOf(TObject));
  end
  else
    inherited Assign(Source);
end;

{ 0x89E228 }
procedure TPersistentObjectList.WriteToFiler(Writer: TVirtualWriter);
var
  I, ObjId: Integer;
  ObjTypes: TList;
  AType: TClass;
begin
  ObjTypes := TList.Create;
  try
    Writer.WriteInteger(0);
    Writer.WriteListBegin;
    for I := 0 to FCount - 1 do
    begin
      if FList^[I] = nil then
      begin
        Writer.WriteBoolean(False);
        Writer.WriteInteger(0);
      end
      else if FList^[I] is TPersistentObject then
      begin
        AType := FList^[I].ClassType;
        ObjId := ObjTypes.IndexOf(Pointer(AType));
        if ObjId < 0 then
        begin
          ObjTypes.Add(Pointer(AType));
          Writer.WriteString(AType.ClassName);
        end
        else
          Writer.WriteInteger(ObjId);
        TPersistentObject(FList^[I]).WriteToFiler(Writer);
      end
      else
      begin
        Writer.WriteBoolean(False);
        Writer.WriteInteger(Integer(PtrInt(FList^[I])));  // PORT: 32-bit on disk
      end;
    end;
    Writer.WriteListEnd;
  finally
    ObjTypes.Free;
  end;
end;

{ 0x89E390. The list is emptied with Clean (VMT slot $4C) before reading. }
procedure TPersistentObjectList.Sub_0089E390(Reader: TVirtualReader; AfterSenderObjectCreated: TNotifyEvent);
var
  ObjTypes: TList;
  C: TPersistentObjectClass;
  Obj: TPersistentObject;
  ArchiveVersion: Integer;
begin
  ObjTypes := TList.Create;
  try
    Clean;
    ArchiveVersion := Reader.ReadInteger;
    if ArchiveVersion = 0 then
    begin
      Reader.ReadListBegin;
      while not Reader.EndOfList do
      begin
        case Ord(Reader.NextValue) and $7F of
          8, 9:   { vaFalse, vaTrue: raw value }
            begin
              Reader.ReadBoolean;
              Sub_0089DD90(TObject(PtrInt(Reader.ReadInteger)));
            end;
          6, 12:  { vaString, vaLString: new class name }
            begin
              C := TPersistentObjectClass(FindClass(Reader.ReadString));
              ObjTypes.Add(Pointer(C));
              Obj := C.Create;
              if Assigned(AfterSenderObjectCreated) then
                AfterSenderObjectCreated(Obj);
              Obj.ReadFromFiler(Reader);
              Sub_0089DD90(Obj);
            end;
          2, 3, 4: { vaInt8..vaInt32: index of a class already seen }
            begin
              C := TPersistentObjectClass(ObjTypes[Reader.ReadInteger]);
              Obj := C.Create;
              if Assigned(AfterSenderObjectCreated) then
                AfterSenderObjectCreated(Obj);
              Obj.ReadFromFiler(Reader);
              Sub_0089DD90(Obj);
            end;
        else
          raise Exception.Create(cBrokenObjectListArchive);
        end;
      end;
      Reader.ReadListEnd;
    end
    else
      Sub_0089D870(ArchiveVersion);
  finally
    ObjTypes.Free;
  end;
end;

{ 0x89E544 }
procedure TPersistentObjectList.ReadFromFiler(Reader: TVirtualReader);
begin
  Sub_0089E390(Reader, AfterObjectCreatedByReader);
end;

{ 0x89E554 }
procedure TPersistentObjectList.Sub_0089E554(Sender: TObject);
begin
end;

procedure TPersistentObjectList.AfterObjectCreatedByReader(Sender: TObject);
begin
  Sub_0089E554(Sender);
end;

{ 0x89E558 }
procedure TPersistentObjectList.Sub_0089E558(Item: TObject);
begin
  Sub_0089DD90(Item);
end;

{ 0x89E560 }
function TPersistentObjectList.Sub_0089E560: TObject;
begin
  if FCount > 0 then
  begin
    Result := FList^[FCount - 1];
    Dec(FCount);
  end
  else
    Result := nil;
end;

{ 0x89E57C }
procedure Sub_0089E57C(List: PPointerObjectList; L, R: Integer; Compare: TObjectListSortCompare);
var
  I, J: Integer;
  P, T: TObject;
begin
  repeat
    I := L;
    J := R;
    P := List^[Cardinal(L + R) shr 1];
    repeat
      while Compare(List^[I], P) < 0 do
        Inc(I);
      while Compare(List^[J], P) > 0 do
        Dec(J);
      if I <= J then
      begin
        T := List^[I];
        List^[I] := List^[J];
        List^[J] := T;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if L < J then
      Sub_0089E57C(List, L, J, Compare);
    L := I;
  until I >= R;
end;

{ 0x89E600 }
procedure TPersistentObjectList.Sub_0089E600(Compare: TObjectListSortCompare);
begin
  if FCount > 1 then
    Sub_0089E57C(FList, 0, FCount - 1, Compare);
end;

{ readable wrappers }
function TPersistentObjectList.Add(Item: TObject): Integer; begin Result := Sub_0089DD90(Item); end;
procedure TPersistentObjectList.AddNils(NbVals: Cardinal); begin Sub_0089DDBC(NbVals); end;
function TPersistentObjectList.AddObjects(ObjectList: TPersistentObjectList): Integer; begin Result := Sub_0089DDF4(ObjectList); end;
procedure TPersistentObjectList.Delete(Index: Integer); begin Sub_0089DE54(Index); end;
procedure TPersistentObjectList.DeleteItems(Index: Integer; NbVals: Cardinal); begin Sub_0089DE84(Index, NbVals); end;
procedure TPersistentObjectList.Exchange(Index1, Index2: Integer); begin Sub_0089DEC0(Index1, Index2); end;
function TPersistentObjectList.First: TObject; begin Result := Sub_0089DED4; end;
function TPersistentObjectList.Get(Index: Integer): TObject; begin Result := Sub_0089DF30(Index); end;
function TPersistentObjectList.IndexOf(Item: TObject): Integer; begin Result := Sub_0089DF38(Item); end;
procedure TPersistentObjectList.Insert(Index: Integer; Item: TObject); begin Sub_0089DF80(Index, Item); end;
function TPersistentObjectList.Last: TObject; begin Result := Sub_0089DFCC; end;
procedure TPersistentObjectList.MoveItem(CurIndex, NewIndex: Integer); begin Sub_0089DFD8(CurIndex, NewIndex); end;
procedure TPersistentObjectList.Put(Index: Integer; Item: TObject); begin Sub_0089E030(Index, Item); end;
function TPersistentObjectList.Remove(Item: TObject): Integer; begin Result := Sub_0089E038(Item); end;
procedure TPersistentObjectList.Pack; begin Sub_0089E058; end;
procedure TPersistentObjectList.SetCapacity(Value: Integer); begin Sub_0089E0C8(Value); end;
procedure TPersistentObjectList.SetCount(Value: Integer); begin Sub_0089E0F0(Value); end;
procedure TPersistentObjectList.DeleteAndFree(Index: Integer); begin Sub_0089E128(Index); end;
function TPersistentObjectList.RemoveAndFree(Item: TObject): Integer; begin Result := Sub_0089E150(Item); end;
procedure TPersistentObjectList.DoClean; begin Sub_0089E17C; end;
procedure TPersistentObjectList.CleanFree; begin Sub_0089E1B4; end;
procedure TPersistentObjectList.CleanAndDestroy; begin Sub_0089E1B4; end;
procedure TPersistentObjectList.ReadFromFilerWithEvent(Reader: TVirtualReader; AfterSenderObjectCreated: TNotifyEvent);
begin Sub_0089E390(Reader, AfterSenderObjectCreated); end;
procedure TPersistentObjectList.Push(Item: TObject); begin Sub_0089E558(Item); end;
function TPersistentObjectList.Pop: TObject; begin Result := Sub_0089E560; end;
procedure TPersistentObjectList.Sort(Compare: TObjectListSortCompare); begin Sub_0089E600(Compare); end;

{ TBinaryReader }

{ 0x89E618 }
procedure TBinaryReader.Read(var Buf; Count: Longint);
begin
  FStream.Read(Buf, Count);
end;

{ 0x89E624. PORT: read into a byte (FPC's TValueType may be wider than one byte). }
function TBinaryReader.Sub_0089E624: TValueType;
var
  B: Byte;
begin
  B := 0;
  FStream.Read(B, 1);
  Result := TValueType(B);
end;

{ 0x89E63C }
function TBinaryReader.NextValue: TValueType;
var
  Position: Int64;
begin
  Position := FStream.Position;
  Result := Sub_0089E624;
  FStream.Position := Position;
end;

{ 0x89E674 }
function TBinaryReader.ReadInteger: Integer;
var
  Small: ShortInt;
  Medium: SmallInt;
begin
  case Ord(Sub_0089E624) of
    2: begin Read(Small, 1); Result := Small; end;     { vaInt8 }
    3: begin Read(Medium, 2); Result := Medium; end;   { vaInt16 }
    4: Read(Result, 4);                                { vaInt32 }
  else
    Result := 0;
    Sub_0089D6B8;
  end;
end;

{ 0x89E6E8 }
function TBinaryReader.ReadBoolean: Boolean;
begin
  case Ord(Sub_0089E624) of
    9: Result := True;    { vaTrue }
    8: Result := False;   { vaFalse }
  else
    Sub_0089D6B8;
    Result := False;
  end;
end;

{ 0x89E710 }
function TBinaryReader.ReadString: AnsiString;
var
  N: Cardinal;
  VType: TValueType;
begin
  N := 0;
  VType := Sub_0089E624;
  case Ord(VType) of
    18, 20:   { vaWString, vaUTF8String }
      begin
        Result := AnsiString(Sub_0089E7E0(VType));
        Exit;
      end;
    6: Read(N, 1);    { vaString }
    12: Read(N, 4);   { vaLString }
  else
    Sub_0089D6B8;
  end;
  SetLength(Result, N);
  if N > 0 then
    Read(Result[1], N);
end;

{ 0x89E7E0 }
function TBinaryReader.Sub_0089E7E0(VType: TValueType): WideString;
var
  N: Cardinal;
  UTF8Buf: AnsiString;
begin
  Result := '';  // PORT: the game's caller always passes an empty temporary
  Read(N, 4);
  case Ord(VType) of
    18:   { vaWString }
      begin
        SetLength(Result, N);
        if N > 0 then
          Read(PWideChar(Result)^, N * 2);
      end;
    20:   { vaUTF8String }
      begin
        SetLength(UTF8Buf, N);
        if N > 0 then
        begin
          Read(UTF8Buf[1], N);
          Result := Sub_0089D580(UTF8Buf);
        end;
      end;
  else
    Sub_0089D6B8;
  end;
end;

{ 0x89E8AC }
function TBinaryReader.ReadFloat: Extended;
begin
  if Ord(Sub_0089E624) = 5 then   { vaExtended }
    Read(Result, SizeOf(Result))
  else
    Sub_0089D6B8;
end;

{ 0x89E8DC }
procedure TBinaryReader.ReadListBegin;
begin
  if Ord(Sub_0089E624) <> 1 then
    Sub_0089D6B8;
end;

{ 0x89E8F4 }
procedure TBinaryReader.ReadListEnd;
begin
  if Ord(Sub_0089E624) <> 0 then
    Sub_0089D6B8;
end;

{ 0x89E90C }
function TBinaryReader.EndOfList: Boolean;
begin
  Result := Ord(NextValue) = 0;
end;

{ TBinaryWriter }

{ 0x89E920 }
procedure TBinaryWriter.Write(const Buf; Count: Longint);
begin
  FStream.Write(Buf, Count);
end;

{ 0x89E92C }
procedure TBinaryWriter.WriteInteger(Value: Integer);
var
  Buffer: TBinaryIntegerBuffer;
begin
  Buffer.Value := Value;
  if (Value >= -128) and (Value <= 127) then
  begin
    Buffer.Kind := 2;   { vaInt8 }
    Write(Buffer, 2);
  end
  else if (Value >= -32768) and (Value <= 32767) then
  begin
    Buffer.Kind := 3;   { vaInt16 }
    Write(Buffer, 3);
  end
  else
  begin
    Buffer.Kind := 4;   { vaInt32 }
    Write(Buffer, 5);
  end;
end;

{ 0x89E988. PORT: the game indexes its table with (Ord(Value) and $7F); only canonical Booleans are supported. }
procedure TBinaryWriter.WriteBoolean(Value: Boolean);
begin
  Write(cBooleanValues[Ord(Value) and 1], 1);
end;

{ 0x89E9A0 }
procedure TBinaryWriter.WriteString(const Value: AnsiString);
var
  SH: TBinaryIntegerBuffer;
begin
  SH.Value := Length(Value);
  if SH.Value <= 255 then
  begin
    SH.Kind := 6;   { vaString }
    Write(SH, 2);
    if SH.Value > 0 then
      Write(PAnsiChar(Value)^, SH.Value);
  end
  else
  begin
    SH.Kind := 12;  { vaLString }
    Write(SH, 5);
    Write(PAnsiChar(Value)^, SH.Value);
  end;
end;

{ 0x89EA1C }
procedure TBinaryWriter.WriteFloat(const Value: Extended);
var
  Buffer: TBinaryFloatBuffer;
begin
  Buffer.Kind := 5;   { vaExtended }
  Buffer.Value := Value;
  Write(Buffer, SizeOf(Buffer));
end;

{ 0x89EA50 }
procedure TBinaryWriter.WriteListBegin;
begin
  Write(cListBegin, 1);
end;

{ 0x89EA64 }
procedure TBinaryWriter.WriteListEnd;
begin
  Write(cListEnd, 1);
end;

{ 0x89EAA8 / 0x89EA78: only the compiler's unit init counter; no user code. }

end.
