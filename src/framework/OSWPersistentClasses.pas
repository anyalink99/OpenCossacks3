unit OSWPersistentClasses;

// Object persistence, binary and text archives, and persistent object lists.
interface

uses Classes;

type
  PObject = ^TObject;

  TVirtualReader = class(TObject) // @size $08
  public
    FStream: TStream; // @offset $04
    constructor Create(Stream: TStream); virtual; // @addr $89D694 @slot $00
    procedure Read(var Buffer; Count: Integer); virtual; abstract; // @slot $04
    function NextValue: TValueType; virtual; abstract; // @slot $08
    property Stream: TStream read FStream;
    procedure ReadTStrings(aStrings: TStrings); // @unbound
    procedure ReadTypeError; // @addr $89D6B8
    function ReadInteger: Integer; virtual; abstract; // @slot $0C
    function ReadBoolean: Boolean; virtual; abstract; // @slot $10
    function ReadString: AnsiString; virtual; abstract; // @slot $14
    function ReadFloat: Extended; virtual; abstract; // @slot $18
    procedure ReadListBegin; virtual; abstract; // @slot $1C
    procedure ReadListEnd; virtual; abstract; // @slot $20
    function EndOfList: Boolean; virtual; abstract; // @slot $24
  end;

  TVirtualWriter = class(TObject) // @size $08
  public
    FStream: TStream; // @offset $04
    constructor Create(Stream: TStream); virtual; // @addr $89D718 @slot $00
    procedure Write(const Buffer; Count: Integer); virtual; abstract; // @slot $04
    property Stream: TStream read FStream;
    procedure WriteTStrings(const aStrings: TStrings; storeObjects: Boolean = True); // @unbound
    procedure WriteInteger(Value: Integer); virtual; abstract; // @slot $08
    procedure WriteBoolean(Value: Boolean); virtual; abstract; // @slot $0C
    procedure WriteString(const Value: AnsiString); virtual; abstract; // @slot $10
    procedure WriteFloat(const Value: Extended); virtual; abstract; // @slot $14
    procedure WriteListBegin; virtual; abstract; // @slot $18
    procedure WriteListEnd; virtual; abstract; // @slot $1C
  end;

  TVirtualReaderClass = class of TVirtualReader;
  TVirtualWriterClass = class of TVirtualWriter;

  IPersistentObject = interface
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPersistentObject = class(TPersistent, IPersistentObject) // @size $08
  protected
{$IFDEF LINUX}
    function QueryInterface(constref IID: TGUID; out Obj): HResult; cdecl;
    function _AddRef: Integer; cdecl;
    function _Release: Integer; cdecl;
{$ELSE}
    function QueryInterface({$IFDEF FPC}constref{$ELSE}const{$ENDIF} IID: TGUID; out Obj): HResult; stdcall; // @addr $89D944
    function _AddRef: Integer; stdcall; // @addr $89D96C
    function _Release: Integer; stdcall; // @addr $89D978
{$ENDIF}
  public
    procedure Assign(Source: TPersistent); override; // @addr $89D79C @slot $08
    constructor Create; virtual; // @addr $89D73C @slot $0C
    constructor CreateFromFiler(reader: TVirtualReader); // @unbound
    function CreateClone: TPersistentObject; virtual; // @addr $89D82C @slot $10
    class function FileSignature: AnsiString; virtual; // @addr $89D84C @slot $14
    class function FileVirtualWriter: TVirtualWriterClass; virtual; // @addr $89D858 @slot $18
    class function FileVirtualReader: TVirtualReaderClass; virtual; // @addr $89D860 @slot $1C
    procedure WriteToFiler(Writer: TVirtualWriter); virtual; // @addr $89D868 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); virtual; // @addr $89D86C @slot $24
    procedure SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass); virtual; // @addr $89D984 @slot $28
    procedure RaiseFilerException(ArchiveVersion: Integer); // @addr $89D870
    destructor Destroy; override; // @addr $89D774
    procedure LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass); virtual; // @addr $89DA50 @slot $2C
    procedure SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass); virtual; // @addr $89DB78 @slot $30
    procedure LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass); virtual; // @addr $89DBE0 @slot $34
    function SaveToString(WriterClass: TVirtualWriterClass): AnsiString; virtual; // @addr $89DC48 @slot $38
    procedure LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass); virtual; // @addr $89DCB4 @slot $3C
  end;

  TPersistentObjectClass = class of TPersistentObject;

  TPointerObjectList = array[0..$0FFFFFFF] of TObject;
  PPointerObjectList = ^TPointerObjectList;
  TObjectListSortCompare = function(Item1, Item2: TObject): Integer;

  TPersistentObjectList = class(TPersistentObject) // @size $1C
  protected
    FList: PPointerObjectList; // @offset $08
    FCount: Integer; // @offset $0C
    FCapacity: Integer; // @offset $10
    FGrowthDelta: Integer; // @offset $14
    FReleaseStorageOnClear: Boolean; // @offset $18
  public
    procedure Error; virtual; // @addr $89DEDC @slot $40
    function Get(Index: Integer): TObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $89DF30
    procedure Put(Index: Integer; Item: TObject); {$IFDEF FPC}inline;{$ENDIF} // @addr $89E030
    procedure SetCapacity(Value: Integer); // @addr $89E0C8
    procedure SetCount(Value: Integer); // @addr $89E0F0
    function GetFirst: TObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $89DED4
    procedure SetFirst(Item: TObject); {$IFDEF FPC}inline;{$ENDIF} // @unbound
    function GetLast: TObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $89DFCC
    procedure SetLast(Item: TObject); {$IFDEF FPC}inline;{$ENDIF} // @unbound
    procedure AfterObjectCreatedByReader(Sender: TObject); virtual; // @addr $89E554 @slot $44
    procedure DoClean; // @addr $89E17C
    constructor Create; override; // @addr $89DD0C @slot $0C
    destructor Destroy; override; // @addr $89DD4C
    procedure Assign(Source: TPersistent); override; // @addr $89E1D0 @slot $08
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $89E228 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $89E544 @slot $24
    procedure ReadFromFilerWithEvent(Reader: TVirtualReader; AfterSenderObjectCreated: TNotifyEvent); // @addr $89E390
    function Add(const Item: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $89DD90
    procedure AddNils(Amount: Cardinal); // @addr $89DDBC
    procedure Delete(Index: Integer); {$IFDEF FPC}inline;{$ENDIF} // @addr $89DE54
    procedure DeleteItems(Index: Integer; Amount: Cardinal); // @addr $89DE84
    procedure Exchange(Index1, Index2: Integer); {$IFDEF FPC}inline;{$ENDIF} // @addr $89DEC0
    procedure Insert(Index: Integer; Item: TObject); // @addr $89DF80
    procedure InsertNils(Index: Integer; Amount: Cardinal); // @unbound
    procedure Move(CurIndex, NewIndex: Integer); // @addr $89DFD8
    function Remove(Item: TObject): Integer; // @addr $89E038
    procedure DeleteAndFree(Index: Integer); // @addr $89E128
    procedure DeleteAndFreeItems(Index: Integer; Amount: Cardinal); // @unbound
    function RemoveAndFree(Item: TObject): Integer; // @addr $89E150
    property GrowthDelta: Integer read FGrowthDelta write FGrowthDelta;
    property ReleaseStorageOnClear: Boolean read FReleaseStorageOnClear write FReleaseStorageOnClear;
    function Expand: TPersistentObjectList; // @unbound
    property Items[Index: Integer]: TObject read Get write Put; default;
    property Count: Integer read FCount write SetCount;
    property List: PPointerObjectList read FList;
    property Capacity: Integer read FCapacity write SetCapacity;
    procedure RequiredCapacity(Value: Integer); {$IFDEF FPC}inline;{$ENDIF} // @unbound
    procedure Pack; // @addr $89E058
    procedure Clear; virtual; // @addr $89DE2C @slot $48
    procedure Clean; virtual; // @addr $89E1A0 @slot $4C
    procedure CleanFree; // @addr $89E1B4
    function IndexOf(Item: TObject): Integer; // @addr $89DF38
    property First: TObject read GetFirst write SetFirst;
    property Last: TObject read GetLast write SetLast;
    procedure Push(Item: TObject); {$IFDEF FPC}inline;{$ENDIF} // @addr $89E558
    function Pop: TObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $89E560
    procedure PopAndFree; // @unbound
    function AddObjects(const List: TPersistentObjectList): Integer; // @addr $89DDF4
    procedure RemoveObjects(const Other: TPersistentObjectList); // @unbound
    procedure Sort(CompareFunc: TObjectListSortCompare); // @addr $89E600
    {$IFDEF FPC}
    procedure Grow;
    procedure GrowCapacity(MinRequired: Integer);
    {$ENDIF}
  end;

  TBinaryReader = class(TVirtualReader) // @size $08
  public
    procedure Read(var Buffer; Count: Integer); override; // @addr $89E618 @slot $04
    function NextValue: TValueType; override; // @addr $89E63C @slot $08
    function ReadInteger: Integer; override; // @addr $89E674 @slot $0C
    function ReadBoolean: Boolean; override; // @addr $89E6E8 @slot $10
    function ReadString: AnsiString; override; // @addr $89E710 @slot $14
    function ReadFloat: Extended; override; // @addr $89E8AC @slot $18
    procedure ReadListBegin; override; // @addr $89E8DC @slot $1C
    procedure ReadListEnd; override; // @addr $89E8F4 @slot $20
    function EndOfList: Boolean; override; // @addr $89E90C @slot $24
    function ReadValue: TValueType; // @addr $89E624
    function ReadWideString(VType: TValueType): WideString; // @addr $89E7E0
  end;

  TBinaryWriter = class(TVirtualWriter) // @size $08
  public
    procedure Write(const Buffer; Count: Integer); override; // @addr $89E920 @slot $04
    procedure WriteInteger(Value: Integer); override; // @addr $89E92C @slot $08
    procedure WriteBoolean(Value: Boolean); override; // @addr $89E988 @slot $0C
    procedure WriteString(const Value: AnsiString); override; // @addr $89E9A0 @slot $10
    procedure WriteFloat(const Value: Extended); override; // @addr $89EA1C @slot $14
    procedure WriteListBegin; override; // @addr $89EA50 @slot $18
    procedure WriteListEnd; override; // @addr $89EA64 @slot $1C
  end;


  TTextReader = class(TVirtualReader) // @size $10
  private
    FValueType: AnsiString; // @offset $08
    FData: AnsiString; // @offset $0C
  protected
    procedure ReadLine(const requestedType: AnsiString = ''); // @unbound
  public
    procedure Read(var Buffer; Count: Integer); override; // @unbound @slot $04
    function NextValue: TValueType; override; // @unbound @slot $08
    function ReadInteger: Integer; override; // @unbound @slot $0C
    function ReadBoolean: Boolean; override; // @unbound @slot $10
    function ReadString: AnsiString; override; // @unbound @slot $14
    function ReadFloat: Extended; override; // @unbound @slot $18
    procedure ReadListBegin; override; // @unbound @slot $1C
    procedure ReadListEnd; override; // @unbound @slot $20
    function EndOfList: Boolean; override; // @unbound @slot $24
  end;

  TTextWriter = class(TVirtualWriter) // @size $0C
  private
    FIndentLevel: Integer; // @offset $08
  protected
    procedure WriteLine(const valueType, data: AnsiString); // @unbound
  public
    constructor Create(Stream: TStream); override; // @unbound @slot $00
    destructor Destroy; override; // @unbound
    procedure Write(const Buffer; Count: Integer); override; // @unbound @slot $04
    procedure WriteInteger(Value: Integer); override; // @unbound @slot $08
    procedure WriteBoolean(Value: Boolean); override; // @unbound @slot $0C
    procedure WriteString(const Value: AnsiString); override; // @unbound @slot $10
    procedure WriteFloat(const Value: Extended); override; // @unbound @slot $14
    procedure WriteListBegin; override; // @unbound @slot $18
    procedure WriteListEnd; override; // @unbound @slot $1C
  end;

function UTF8ToWideString(const S: AnsiString): WideString; // @addr $89D580

procedure POListQuickSort(SortList: PPointerObjectList; L, R: Integer; CompareFunc: TObjectListSortCompare); // @addr $89E57C

procedure RaiseFilerException(AClass: TClass; ArchiveVersion: Integer); // @addr $89D4AC

implementation
// @unit-initialization $89EAA8
// @unit-finalization $89EA78

uses SysUtils, OSWApplicationFileIO;

type
  EInvalidFileSignature = class(Exception) // @size $0C
  end;
  EFilerException = class(Exception) // @size $0C
  end;

  TReaderFactory = class of TVirtualReader;
  TWriterFactory = class of TVirtualWriter;
  TPersistentItemFactory = class of TPersistentObject;
  {$IFNDEF FPC}
  PtrInt = Integer;
  PtrUInt = Cardinal;
  {$ENDIF}

resourcestring
  cInvalidFileSignature = 'Invalid file signature';
  cUnknownArchiveVersion = ': unknown archive version ';
  cBrokenObjectListArchive = 'Broken ObjectList archive';
  cListIndexError = 'Invalid list index';

// Adapted from GLScene PersistentClasses.pas, revision 3483 (Mozilla Public License).
const
   cVTInteger     = 'Int';
   cVTFloat       = 'Float';
   cVTString      = 'Str';
   cVTBoolean     = 'Bool';
   cVTRaw         = 'Raw';
   cVTListBegin   = '{';
   cVTListEnd     = '}';

   cTrue    = 'True';
   cFalse   = 'False';

{ @routine $89D4AC RaiseFilerException }
procedure RaiseFilerException(AClass: TClass; ArchiveVersion: Integer);
begin
  raise EFilerException.Create(AClass.ClassName + cUnknownArchiveVersion + IntToStr(ArchiveVersion));
end;
{ @end $89D4AC }

{ @routine $89D580 UTF8ToWideString }
function UTF8ToWideString(const S: AnsiString): WideString;
const
  BytesFromUTF8: array[0..255] of Byte = (
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5); // @addr $8FB31C
  OffsetsFromUTF8: array[0..5] of Cardinal = ($00000000, $00003080, $000E2080, $03C82080, $FA082080, $82082080); // @addr $8FB41C
  MaximumUCS2: Cardinal = $FFFF; // @addr $8FB434
  MaximumUCS4: Cardinal = $7FFFFFFF; // @addr $8FB438
  ReplacementCharacter: Cardinal = $FFFD; // @addr $8FB43C
  HalfShift: Integer = 10; // @addr $8FB440
  HalfBase: Cardinal = $10000; // @addr $8FB444
  HalfMask: Cardinal = $3FF; // @addr $8FB448
  SurrogateHighStart: Cardinal = $D800; // @addr $8FB44C
  SurrogateLowStart: Cardinal = $DC00; // @addr $8FB450
var
   sLength, L, J, T : Cardinal;
   ch : Cardinal;
   extraBytesToWrite : Word;
begin
   sLength:=Length(s);
   if sLength=0 then begin
      Result:='';
      Exit;
   end;
   SetLength(Result, sLength);
   L:=1;
   T:=1;
   while L<=Cardinal(sLength) do begin
      ch := 0;
      extraBytesToWrite := bytesFromUTF8[Ord(S[L])];
      for J:=extraBytesToWrite downto 1 do begin
         ch:=ch+Ord(S[L]);
         Inc(L);
         ch:=ch shl 6;
      end;
      ch:=ch+Ord(S[L]);
      Inc(L);
      ch:=ch-offsetsFromUTF8[extraBytesToWrite];
      if ch<=MaximumUCS2 then begin
         Result[T]:=WideChar(ch);
         Inc(T);
      end else if ch>MaximumUCS4 then begin
         Result[T]:=WideChar(ReplacementCharacter);
         Inc(T);
      end else begin
         ch:=ch-halfBase;
         Result[T]:=WideChar((ch shr halfShift)+SurrogateHighStart);
         Inc(T);
         Result[T]:=WideChar((ch and halfMask)+SurrogateLowStart);
         Inc(T);
      end;
   end;
   SetLength(Result, T-1);
end;
{ @end $89D580 }

{ @routine $89D694 TVirtualReader_Create }
constructor TVirtualReader.Create(Stream: TStream);
begin
   FStream:=Stream;
end;
{ @end $89D694 }

{ @routine $89D6B8 TVirtualReader_ReadTypeError }
procedure TVirtualReader.ReadTypeError;
begin
  raise EReadError.CreateFmt('%s, read type error', [ClassName]);
end;
{ @end $89D6B8 }

procedure TVirtualReader.ReadTStrings(aStrings : TStrings);
var
   i : Integer;
   objectsStored : Boolean;
begin
   aStrings.BeginUpdate;
   aStrings.Clear;
   objectsStored:=ReadBoolean;
   i:=ReadInteger;
   if objectsStored then while i>0 do begin
      aStrings.AddObject(ReadString, TObject(PtrInt(ReadInteger)));
      Dec(i);
   end else while i>0 do begin
      aStrings.Add(ReadString);
      Dec(i);
   end;
   aStrings.EndUpdate;
end;

{ @routine $89D718 TVirtualWriter_Create }
constructor TVirtualWriter.Create(Stream: TStream);
begin
   FStream:=Stream;
end;
{ @end $89D718 }

procedure TVirtualWriter.WriteTStrings(const aStrings : TStrings;
                                       storeObjects : Boolean);
var
   i : Integer;
begin
   writeBoolean(storeObjects);
   if Assigned(aStrings) then begin
      WriteInteger(aStrings.Count);
      if storeObjects then for i:=0 to aStrings.Count-1 do begin
         WriteString(aStrings[i]);
         WriteInteger(Integer(PtrInt(aStrings.Objects[i])));
      end else for i:=0 to aStrings.Count-1 do WriteString(aStrings[i]);
   end else WriteInteger(0);
end;

{ @routine $89D73C TPersistentObject_Create }
constructor TPersistentObject.Create;
begin
  inherited Create;
end;
{ @end $89D73C }

constructor TPersistentObject.CreateFromFiler(reader : TVirtualReader);
begin
   Create;
   ReadFromFiler(reader);
end;

{ @routine $89D774 TPersistentObject_Destroy }
destructor TPersistentObject.Destroy;
begin
  inherited;
end;
{ @end $89D774 }

{ @routine $89D79C TPersistentObject_Assign }
procedure TPersistentObject.Assign(Source: TPersistent);
var
  Stream: TStringStream;
begin
  if Source.ClassType = Self.ClassType then
  begin
    Stream := TStringStream.Create('');
    try
      TPersistentObject(Source).SaveToStream(Stream, nil);
      Stream.Position := 0;
      LoadFromStream(Stream, nil);
    finally
      Stream.Free;
    end;
  end
  else
    inherited;
end;
{ @end $89D79C }

{ @routine $89D82C TPersistentObject_CreateClone }
function TPersistentObject.CreateClone: TPersistentObject;
type
  TPersistentCloneClass = class of TPersistentObject;
begin
  Result := TPersistentCloneClass(ClassType).Create;
  Result.Assign(Self);
end;
{ @end $89D82C }

{ @routine $89D84C TPersistentObject_FileSignature }
class function TPersistentObject.FileSignature: AnsiString;
begin
  Result := '';
end;
{ @end $89D84C }

{ @routine $89D858 TPersistentObject_FileVirtualWriter }
class function TPersistentObject.FileVirtualWriter: TVirtualWriterClass;
begin
  Result := TBinaryWriter;
end;
{ @end $89D858 }

{ @routine $89D860 TPersistentObject_FileVirtualReader }
class function TPersistentObject.FileVirtualReader: TVirtualReaderClass;
begin
  Result := TBinaryReader;
end;
{ @end $89D860 }

{ @routine $89D868 TPersistentObject_WriteToFiler }
procedure TPersistentObject.WriteToFiler(Writer: TVirtualWriter);
begin
end;
{ @end $89D868 }

{ @routine $89D86C TPersistentObject_ReadFromFiler }
procedure TPersistentObject.ReadFromFiler(Reader: TVirtualReader);
begin
end;
{ @end $89D86C }

{ @routine $89D870 TPersistentObject_RaiseFilerException }
procedure TPersistentObject.RaiseFilerException(ArchiveVersion: Integer);
begin
  raise EFilerException.Create(ClassName + cUnknownArchiveVersion + IntToStr(ArchiveVersion));
end;
{ @end $89D870 }

{ @routine $89D944 TPersistentObject_QueryInterface }
function TPersistentObject.QueryInterface({$IFDEF FPC}constref{$ELSE}const{$ENDIF} IID: TGUID; out Obj): HResult;
begin
  if GetInterface(IID, Obj) then
    Result := 0
  else
    Result := E_NOINTERFACE;
end;
{ @end $89D944 }

{ @routine $89D96C TPersistentObject__AddRef }
function TPersistentObject._AddRef: Integer;
begin
  Result := 1;
end;
{ @end $89D96C }

{ @routine $89D978 TPersistentObject__Release }
function TPersistentObject._Release: Integer;
begin
  Result := 0;
end;
{ @end $89D978 }

{ @routine $89D984 TPersistentObject_SaveToStream }
procedure TPersistentObject.SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass);
var
  Signature: AnsiString;
  Writer: TVirtualWriter;
begin
  if WriterClass = nil then WriterClass := TBinaryWriter;
  Writer := TWriterFactory(WriterClass).Create(Stream);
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
{ @end $89D984 }

{ @routine $89DA50 TPersistentObject_LoadFromStream }
procedure TPersistentObject.LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass);
var
  Signature: AnsiString;
  Reader: TVirtualReader;
begin
  if ReaderClass = nil then ReaderClass := TBinaryReader;
  Reader := TReaderFactory(ReaderClass).Create(Stream);
  try
    if FileSignature <> '' then
    begin
      SetLength(Signature, Length(FileSignature));
      Reader.Read(Signature[1], Length(FileSignature));
      if Signature <> FileSignature then raise EInvalidFileSignature.Create(cInvalidFileSignature);
    end;
    ReadFromFiler(Reader);
  finally
    Reader.Free;
  end;
end;
{ @end $89DA50 }

{ @routine $89DB78 TPersistentObject_SaveToFile }
procedure TPersistentObject.SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass);
var
  Stream: TStream;
begin
  if WriterClass = nil then WriterClass := FileVirtualWriter;
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream, WriterClass);
  finally
    Stream.Free;
  end;
end;
{ @end $89DB78 }

{ @routine $89DBE0 TPersistentObject_LoadFromFile }
procedure TPersistentObject.LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass);
var
  Stream: TStream;
begin
  if ReaderClass = nil then ReaderClass := FileVirtualReader;
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromStream(Stream, ReaderClass);
  finally
    Stream.Free;
  end;
end;
{ @end $89DBE0 }

{ @routine $89DC48 TPersistentObject_SaveToString }
function TPersistentObject.SaveToString(WriterClass: TVirtualWriterClass): AnsiString;
var
   ss : TStringStream;
begin
   ss:=TStringStream.Create('');
   try
      SaveToStream(ss, writerClass);
      Result:=ss.DataString;
   finally
      ss.Free;
   end;
end;
{ @end $89DC48 }

{ @routine $89DCB4 TPersistentObject_LoadFromString }
procedure TPersistentObject.LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass);
var
   ss : TStringStream;
begin
   ss:=TStringStream.Create(data);
   try
      LoadFromStream(ss, readerClass);
   finally
      ss.Free;
   end;
end;
{ @end $89DCB4 }

{ @routine $89DD0C TPersistentObjectList_Create }
constructor TPersistentObjectList.Create;
begin
  FReleaseStorageOnClear := True;
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $89DD0C }

{ @routine $89DD4C TPersistentObjectList_Destroy }
destructor TPersistentObjectList.Destroy;
begin
  if (Self <> nil) and (FList <> nil) then
  begin
    SetCount(0);
    SetCapacity(0);
  end;
  inherited Destroy;
end;
{ @end $89DD4C }

{$IFDEF FPC}
procedure TPersistentObjectList.Grow;
var
  Step, Half: Integer;
begin
  Step := FGrowthDelta;
  if Step <= 0 then
    Step := 16;
  Half := FCapacity shr 1;
  if (FCapacity >= 64) and (Half > Step) then
    SetCapacity(FCapacity + Half)
  else
    SetCapacity(FCapacity + Step);
end;

procedure TPersistentObjectList.GrowCapacity(MinRequired: Integer);
var
  Step, Half, NewCap: Integer;
begin
  if MinRequired <= FCapacity then
    Exit;
  if FCapacity = 0 then
  begin
    SetCapacity(MinRequired);
    Exit;
  end;
  Step := FGrowthDelta;
  if Step <= 0 then
    Step := 16;
  Half := FCapacity shr 1;
  if (FCapacity >= 64) and (Half > Step) then
    NewCap := FCapacity + Half
  else
    NewCap := FCapacity + Step;
  if NewCap < MinRequired then
    NewCap := MinRequired;
  SetCapacity(NewCap);
end;
{$ENDIF}

{ @routine $89DD90 TPersistentObjectList_Add }
function TPersistentObjectList.Add(const Item: TObject): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    {$IFDEF FPC}
    Grow;
    {$ELSE}
    SetCapacity(FCapacity + FGrowthDelta);
    {$ENDIF}
  FList^[Result] := Item;
  Inc(FCount);
end;
{ @end $89DD90 }

{ @routine $89DDBC TPersistentObjectList_AddNils }
procedure TPersistentObjectList.AddNils(Amount: Cardinal);
begin
  if Integer(Amount) + FCount > FCapacity then
    {$IFDEF FPC}
    GrowCapacity(Integer(Amount) + FCount);
    {$ELSE}
    SetCapacity(Integer(Amount) + FCount);
    {$ENDIF}
  FillChar(FList^[FCount], Integer(Amount) * SizeOf(Pointer), 0);
  Inc(FCount, Integer(Amount));
end;
{ @end $89DDBC }

{ @routine $89DDF4 TPersistentObjectList_AddObjects }
function TPersistentObjectList.AddObjects(const List: TPersistentObjectList): Integer;
begin
  if Assigned(List) then
  begin
    Result := FCount;
    if List.FCount > 0 then
    begin
      SetCount(List.FCount + Result);
      System.Move(List.FList^[0], FList^[Result], List.FCount * SizeOf(Pointer));
    end;
  end
  else
    Result := 0;
end;
{ @end $89DDF4 }

{ @scaffold TPersistentObjectList_RemoveObjects }
procedure TPersistentObjectList.RemoveObjects(const Other: TPersistentObjectList);
var
  Index: Integer;
begin
  for Index := 0 to Other.Count - 1 do Remove(Other[Index]);
end;
{ @endscaffold TPersistentObjectList_RemoveObjects }

{ @routine $89DE2C TPersistentObjectList_Clear }
procedure TPersistentObjectList.Clear;
begin
  if Assigned(Self) and Assigned(FList) then
  begin
    SetCount(0);
    if FReleaseStorageOnClear then
      SetCapacity(0);
  end;
end;
{ @end $89DE2C }

{ @routine $89DE54 TPersistentObjectList_Delete }
procedure TPersistentObjectList.Delete(Index: Integer);
begin
  Dec(FCount);
  if Index < FCount then
    System.Move(FList^[Index + 1], FList^[Index],
      {$IFDEF FPC}PtrInt(FCount - Index){$ELSE}(FCount - Index){$ENDIF} * SizeOf(Pointer));
end;
{ @end $89DE54 }

{ @routine $89DE84 TPersistentObjectList_DeleteItems }
procedure TPersistentObjectList.DeleteItems(Index: Integer; Amount: Cardinal);
begin
  if Amount > 0 then
  begin
    if Index + Integer(Amount) < FCount then
      System.Move(FList^[Index + Integer(Amount)], FList^[Index],
        (FCount - Index - Integer(Amount)) * SizeOf(Pointer));
    Dec(FCount, Amount);
  end;
end;
{ @end $89DE84 }

{ @routine $89DEC0 TPersistentObjectList_Exchange }
procedure TPersistentObjectList.Exchange(Index1, Index2: Integer);
var
  Item: TObject;
  List: PPointerObjectList;
begin
  List := FList;
  Item := List^[Index1];
  List^[Index1] := List^[Index2];
  List^[Index2] := Item;
end;
{ @end $89DEC0 }

{ @scaffold TPersistentObjectList_Expand }
function TPersistentObjectList.Expand: TPersistentObjectList;
begin
  if FCount = FCapacity then
    {$IFDEF FPC}
    Grow;
    {$ELSE}
    SetCapacity(FCapacity + FGrowthDelta);
    {$ENDIF}
  Result := Self;
end;
{ @endscaffold TPersistentObjectList_Expand }

{ @routine $89DED4 TPersistentObjectList_GetFirst }
function TPersistentObjectList.GetFirst: TObject;
begin
  Result := FList^[0];
end;
{ @end $89DED4 }

{ @scaffold TPersistentObjectList_SetFirst }
procedure TPersistentObjectList.SetFirst(Item: TObject);
begin
  FList^[0] := Item;
end;
{ @endscaffold TPersistentObjectList_SetFirst }

{ @routine $89DEDC TPersistentObjectList_Error }
procedure TPersistentObjectList.Error;
begin
  raise EListError.Create(cListIndexError);
end;
{ @end $89DEDC }

{ @routine $89DF30 TPersistentObjectList_Get }
function TPersistentObjectList.Get(Index: Integer): TObject;
begin
  Result := FList^[Index];
end;
{ @end $89DF30 }

{ @routine $89DF38 TPersistentObjectList_IndexOf }
function TPersistentObjectList.IndexOf(Item: TObject): Integer;
{$IFDEF FPC}
var
  P: PPointerObjectList;
  I, N, Limit: PtrInt;
begin
  N := FCount;
  if N <= 0 then
  begin
    Result := -1;
    Exit;
  end;
  P := FList;
  I := 0;
  Limit := N - 3;
  while I < Limit do
  begin
    if P^[0] = Item then
    begin
      Result := Integer(I);
      Exit;
    end;
    if P^[1] = Item then
    begin
      Result := Integer(I + 1);
      Exit;
    end;
    if P^[2] = Item then
    begin
      Result := Integer(I + 2);
      Exit;
    end;
    if P^[3] = Item then
    begin
      Result := Integer(I + 3);
      Exit;
    end;
    P := PPointerObjectList(PtrUInt(P) + 4 * SizeOf(Pointer));
    Inc(I, 4);
  end;
  while I < N do
  begin
    if P^[0] = Item then
    begin
      Result := Integer(I);
      Exit;
    end;
    P := PPointerObjectList(PtrUInt(P) + SizeOf(Pointer));
    Inc(I);
  end;
  Result := -1;
end;
{$ELSE}
var
  Count: Integer;
  Items: PPointerObjectList;
begin
  if FCount <= 0 then
    Result := -1
  else
  begin
    Count := FCount;
    Items := FList;
    asm
      mov eax, Item
      mov ecx, Count
      mov edx, ecx
      push edi
      mov edi, Items
      repne scasd
      jz @Found
      mov edx, -1
      jmp @StoreResult
    @Found:
      sub edx, ecx
      dec edx
    @StoreResult:
      mov Result, edx
      pop edi
    end;
  end;
end;
{$ENDIF}
{ @end $89DF38 }

{ @routine $89DF80 TPersistentObjectList_Insert }
procedure TPersistentObjectList.Insert(Index: Integer; Item: TObject);
begin
  if FCount = FCapacity then
    {$IFDEF FPC}
    Grow;
    {$ELSE}
    SetCapacity(FCapacity + FGrowthDelta);
    {$ENDIF}
  if Index < FCount then
    System.Move(FList^[Index], FList^[Index + 1], (FCount - Index) * SizeOf(Pointer));
  FList^[Index] := Item;
  Inc(FCount);
end;
{ @end $89DF80 }

{ @scaffold TPersistentObjectList_InsertNils }
procedure TPersistentObjectList.InsertNils(Index: Integer; Amount: Cardinal);
var
  NewCount: Integer;
begin
  if Amount > 0 then
  begin
    NewCount := FCount + Integer(Amount);
    if NewCount > FCapacity then
      {$IFDEF FPC}GrowCapacity(NewCount){$ELSE}SetCapacity(NewCount){$ENDIF};
    if Index < FCount then
      System.Move(FList^[Index], FList^[Index + Integer(Amount)], (FCount - Index) * SizeOf(Pointer));
    FillChar(FList^[Index], Integer(Amount) * SizeOf(Pointer), 0);
    FCount := NewCount;
  end;
end;
{ @endscaffold TPersistentObjectList_InsertNils }

{ @routine $89DFCC TPersistentObjectList_GetLast }
function TPersistentObjectList.GetLast: TObject;
begin
  Result := FList^[FCount - 1];
end;
{ @end $89DFCC }

{ @scaffold TPersistentObjectList_SetLast }
procedure TPersistentObjectList.SetLast(Item: TObject);
begin
  FList^[FCount - 1] := Item;
end;
{ @endscaffold TPersistentObjectList_SetLast }

{ @routine $89DFD8 TPersistentObjectList_Move }
procedure TPersistentObjectList.Move(CurIndex, NewIndex: Integer);
var
   item : TObject;
begin
   if curIndex<>newIndex then begin
      item:=List[curIndex];
      if curIndex<newIndex then begin
         System.Move(List[curIndex+1], List[curIndex], (newIndex-curIndex)*SizeOf(Pointer));
      end else begin
         System.Move(List[newIndex], List[newIndex+1], (curIndex-newIndex)*SizeOf(Pointer));
      end;
      List[newIndex]:=item;
   end;
end;
{ @end $89DFD8 }

{ @routine $89E030 TPersistentObjectList_Put }
procedure TPersistentObjectList.Put(Index: Integer; Item: TObject);
begin
  FList^[Index] := Item;
end;
{ @end $89E030 }

{ @routine $89E038 TPersistentObjectList_Remove }
function TPersistentObjectList.Remove(Item: TObject): Integer;
begin
  Result := IndexOf(Item);
  if Result >= 0 then
    Delete(Result);
end;
{ @end $89E038 }

{ @routine $89E058 TPersistentObjectList_Pack }
procedure TPersistentObjectList.Pack;
{$IFDEF FPC}
var
  I, WriteIdx, N, Limit: PtrInt;
  P, Scan: PPointerObjectList;
  Item: TObject;
begin
  N := FCount - 1;
  if N < 0 then
    Exit;
  P := FList;
  while (N >= 0) and (P^[N] = nil) do
    Dec(N);
  if N < 0 then
  begin
    FCount := 0;
    Exit;
  end;
  I := 0;
  Limit := N - 2;
  Scan := P;
  while I < Limit do
  begin
    if Scan^[0] = nil then
      Break;
    if Scan^[1] = nil then
    begin
      Inc(I);
      Break;
    end;
    if Scan^[2] = nil then
    begin
      Inc(I, 2);
      Break;
    end;
    if Scan^[3] = nil then
    begin
      Inc(I, 3);
      Break;
    end;
    Scan := PPointerObjectList(PtrUInt(Scan) + 4 * SizeOf(Pointer));
    Inc(I, 4);
  end;
  while (I <= N) and (P^[I] <> nil) do
    Inc(I);
  if I > N then
  begin
    FCount := Integer(N + 1);
    Exit;
  end;
  WriteIdx := I;
  Inc(I);
  while I <= N do
  begin
    Item := P^[I];
    if Item <> nil then
    begin
      P^[WriteIdx] := Item;
      Inc(WriteIdx);
    end;
    Inc(I);
  end;
  FCount := Integer(WriteIdx);
end;
{$ELSE}
var
   i, j, n : Integer;
   p : PPointerObjectList;
   pk : PObject;
begin
   p:=List;
   n:=Count-1;
   while (n>=0) and (p[n]=nil) do Dec(n);
   for i:=0 to n do begin
      if p[i]=nil then begin
         pk:=@p[i];
         for j:=i+1 to n do begin
            if p[j]<>nil then begin
               pk^:=p[j];
               Inc(pk);
            end;
         end;
         SetCount((PtrUInt(pk)-PtrUInt(p)) div SizeOf(Pointer));
         Exit;
      end;
   end;
   SetCount(n+1);
end;
{$ENDIF}
{ @end $89E058 }

{ @routine $89E0C8 TPersistentObjectList_SetCapacity }
procedure TPersistentObjectList.SetCapacity(Value: Integer);
begin
  if Value <> FCapacity then
  begin
    if Value < FCount then
      FCount := Value;
    ReallocMem(FList, {$IFDEF CPUX86_64}PtrUInt(Value) * SizeOf(Pointer){$ELSE}Value * SizeOf(Pointer){$ENDIF});
    FCapacity := Value;
  end;
end;
{ @end $89E0C8 }

{ @scaffold TPersistentObjectList_RequiredCapacity }
procedure TPersistentObjectList.RequiredCapacity(Value: Integer);
begin
  if FCapacity < Value then SetCapacity(Value);
end;
{ @endscaffold TPersistentObjectList_RequiredCapacity }

{ @routine $89E0F0 TPersistentObjectList_SetCount }
procedure TPersistentObjectList.SetCount(Value: Integer);
begin
  if Value > FCapacity then
    {$IFDEF FPC}GrowCapacity(Value){$ELSE}SetCapacity(Value){$ENDIF};
  if Value > FCount then
    FillChar(FList^[FCount], (Value - FCount) * SizeOf(Pointer), 0);
  FCount := Value;
end;
{ @end $89E0F0 }

{ @routine $89E128 TPersistentObjectList_DeleteAndFree }
procedure TPersistentObjectList.DeleteAndFree(Index: Integer);
var
  Obj: TObject;
begin
  Obj := Get(Index);
  Delete(Index);
  Obj.Free;
end;
{ @end $89E128 }

{ @scaffold TPersistentObjectList_DeleteAndFreeItems }
procedure TPersistentObjectList.DeleteAndFreeItems(Index: Integer; Amount: Cardinal);
var
  ItemIndex, LastIndex: Integer;
begin
  LastIndex := Index + Integer(Amount);
  if LastIndex >= FCount then LastIndex := FCount - 1;
  for ItemIndex := Index to LastIndex do FList^[ItemIndex].Free;
  DeleteItems(Index, Amount);
end;
{ @endscaffold TPersistentObjectList_DeleteAndFreeItems }

{ @routine $89E150 TPersistentObjectList_RemoveAndFree }
function TPersistentObjectList.RemoveAndFree(Item: TObject): Integer;
begin
  Result := IndexOf(Item);
  if Result >= 0 then
  begin
    Delete(Result);
    Item.Free;
  end;
end;
{ @end $89E150 }

{ @routine $89E17C TPersistentObjectList_DoClean }
procedure TPersistentObjectList.DoClean;
var
  I: Integer;
begin
  I := FCount - 1;
  while I >= 0 do
  begin
    if I < FCount then FList^[I].Free;
    Dec(I);
  end;
end;
{ @end $89E17C }

{ @routine $89E1A0 TPersistentObjectList_Clean }
procedure TPersistentObjectList.Clean;
begin
  DoClean;
  Clear;
end;
{ @end $89E1A0 }

{ @routine $89E1B4 TPersistentObjectList_CleanFree }
procedure TPersistentObjectList.CleanFree;
begin
  if Self <> nil then
  begin
    Clean;
    Destroy;
  end;
end;
{ @end $89E1B4 }

{ @routine $89E1D0 TPersistentObjectList_Assign }
procedure TPersistentObjectList.Assign(Source: TPersistent);
begin
  if Source.ClassType = TPersistentObjectList then
    with TPersistentObjectList(Source) do
    begin
      Self.FReleaseStorageOnClear := FReleaseStorageOnClear;
      Self.FGrowthDelta := FGrowthDelta;
      Self.SetCapacity(FCapacity);
      Self.SetCount(FCount);
      if Self.FCount > 0 then
        System.Move(FList^, Self.FList^, Self.FCount * SizeOf(Pointer));
    end
  else
    inherited;
end;
{ @end $89E1D0 }

{ @routine $89E228 TPersistentObjectList_WriteToFiler }
procedure TPersistentObjectList.WriteToFiler(Writer: TVirtualWriter);
var
   i, objId : integer;
   objTypes : TList;
   aType : TClass;
begin
   objTypes:=TList.Create;
   try
      with writer do begin
         WriteInteger(0);
         WriteListBegin;
         for i:=0 to FCount-1 do begin
            if FList[i]=nil then begin
               WriteBoolean(False);
               WriteInteger(0);
            end else if (FList^[i] is TPersistentObject) then begin
               aType:=FList[i].ClassType;
               objId:=objTypes.IndexOf(aType);
               if objId<0 then begin
                  objTypes.Add(aType);
                  WriteString(aType.ClassName);
               end else begin
                  WriteInteger(objId);
               end;
               TPersistentObject(FList[i]).WriteToFiler(writer);
            end else begin
               WriteBoolean(False);
               WriteInteger(Integer(PtrInt(FList[i])));
            end;
         end;
         WriteListEnd;
      end;
   finally
      objTypes.Free;
   end;
end;
{ @end $89E228 }

{ @routine $89E390 TPersistentObjectList_ReadFromFilerWithEvent }
procedure TPersistentObjectList.ReadFromFilerWithEvent(Reader: TVirtualReader; AfterSenderObjectCreated: TNotifyEvent);
var
  ClassList: TList;
  ArchiveVersion: Integer;
  Item: TPersistentObject;
  ItemClass: TPersistentItemFactory;
begin
  ClassList := TList.Create;
  try
    Clean;
    with Reader do
    begin
      ArchiveVersion := ReadInteger;
      if ArchiveVersion = 0 then
      begin
        ReadListBegin;
        while not EndOfList do
          case Cardinal(NextValue) of
            Cardinal(vaFalse), Cardinal(vaTrue):
              begin
                ReadBoolean;
                Add(TObject(PtrInt(ReadInteger)));
              end;
            Cardinal(vaString), Cardinal(vaLString):
              begin
                ItemClass := TPersistentItemFactory(FindClass(ReadString));
                ClassList.Add(ItemClass);
                Item := ItemClass.Create;
                if Assigned(AfterSenderObjectCreated) then AfterSenderObjectCreated(Item);
                Item.ReadFromFiler(Reader);
                Add(Item);
              end;
            Cardinal(vaInt8), Cardinal(vaInt16), Cardinal(vaInt32):
              begin
                ItemClass := TPersistentItemFactory(ClassList[ReadInteger]);
                Item := ItemClass.Create;
                if Assigned(AfterSenderObjectCreated) then AfterSenderObjectCreated(Item);
                Item.ReadFromFiler(Reader);
                Add(Item);
              end;
          else
            raise Exception.Create(cBrokenObjectListArchive);
          end;
        ReadListEnd;
      end
      else
        RaiseFilerException(ArchiveVersion);
    end;
  finally
    ClassList.Free;
  end;
end;
{ @end $89E390 }

{ @routine $89E544 TPersistentObjectList_ReadFromFiler }
procedure TPersistentObjectList.ReadFromFiler(Reader: TVirtualReader);
begin
   ReadFromFilerWithEvent(reader, AfterObjectCreatedByReader);
end;
{ @end $89E544 }

{ @routine $89E554 TPersistentObjectList_AfterObjectCreatedByReader }
procedure TPersistentObjectList.AfterObjectCreatedByReader(Sender: TObject);
begin
end;
{ @end $89E554 }

{ @routine $89E558 TPersistentObjectList_Push }
procedure TPersistentObjectList.Push(Item: TObject);
begin
  Add(Item);
end;
{ @end $89E558 }

{ @routine $89E560 TPersistentObjectList_Pop }
function TPersistentObjectList.Pop: TObject;
begin
  if FCount > 0 then
  begin
    Result := FList^[FCount - 1];
    Dec(FCount);
  end
  else
    Result := nil;
end;
{ @end $89E560 }

{ @scaffold TPersistentObjectList_PopAndFree }
procedure TPersistentObjectList.PopAndFree;
begin
  Pop.Free;
end;
{ @endscaffold TPersistentObjectList_PopAndFree }

{ @routine $89E57C POListQuickSort }
procedure POListQuickSort(SortList: PPointerObjectList; L, R: Integer; CompareFunc: TObjectListSortCompare);
var
   I, J : Integer;
   P, T : TObject;
begin
   repeat
      I:=L;
      J:=R;
      P:=SortList[(L+R) shr 1];
      repeat
         while compareFunc(SortList[I], P)<0 do Inc(I);
         while compareFunc(SortList[J], P)>0 do Dec(J);
         if I<=J then begin
            T := SortList^[I];
            SortList^[I] := SortList^[J];
            SortList^[J] := T;
            Inc(I);
            Dec(J);
         end;
      until I > J;
      if L<J then
         POListQuickSort(SortList, L, J, compareFunc);
      L:=I;
   until I>=R;
end;
{ @end $89E57C }

{ @routine $89E600 TPersistentObjectList_Sort }
procedure TPersistentObjectList.Sort(CompareFunc: TObjectListSortCompare);
begin
   if Count>1 then
      POListQuickSort(FList, 0, Count-1, compareFunc);
end;
{ @end $89E600 }

{$IFDEF FPC}
{$IFNDEF FPC_HAS_TYPE_EXTENDED}
type
  TExtended80Bytes = array[0..9] of Byte;

procedure DoubleToExtended80(Value: Double; out Dest: TExtended80Bytes);
var
  Bits, Mant: QWord;
  Exp: Word;
  Sign: Boolean;
begin
  Move(Value, Bits, SizeOf(Bits));
  Mant := (Bits and QWord($000FFFFFFFFFFFFF)) shl 12;
  Exp := Word((Bits shr 52) and $7FF);
  Sign := (Bits and QWord($8000000000000000)) <> 0;
  case Exp of
    0:
      if Mant <> 0 then
      begin
        Exp := 16383 - 1022;
        while (Mant and QWord($8000000000000000)) = 0 do
        begin
          Dec(Exp);
          Mant := Mant shl 1;
        end;
        Dec(Exp);
      end;
    2047:
      begin
        Exp := $7FFF;
        if Mant <> 0 then
          Mant := (Mant shr 1) or QWord($C000000000000000)
        else
          Mant := QWord($8000000000000000);
      end;
  else
    begin
      Inc(Exp, 16383 - 1023);
      Mant := (Mant shr 1) or QWord($8000000000000000);
    end;
  end;
  if Sign then
    Exp := Exp or $8000;
  Move(Mant, Dest[0], 8);
  Move(Exp, Dest[8], 2);
end;

function Extended80ToDouble(const Src: TExtended80Bytes): Double;
var
  Mant, Bits, RoundedMant, Half, Rem: QWord;
  ExpWord: Word;
  Exp, Shift: Integer;
  Sign: Boolean;
begin
  Move(Src[0], Mant, 8);
  Move(Src[8], ExpWord, 2);
  Sign := (ExpWord and $8000) <> 0;
  Exp := ExpWord and $7FFF;
  if Exp = 0 then
    Bits := 0
  else if Exp = $7FFF then
  begin
    if (Mant and QWord($7FFFFFFFFFFFFFFF)) = 0 then
      Bits := QWord($7FF0000000000000)
    else
      Bits := QWord($7FF8000000000000) or ((Mant shr 11) and QWord($0007FFFFFFFFFFFF));
  end
  else
  begin
    Exp := Exp - 16383 + 1023;
    if Exp >= 2047 then
      Bits := QWord($7FF0000000000000)
    else if Exp <= 0 then
    begin
      if Exp < -52 then
        Bits := 0
      else if Exp = -52 then
      begin
        if Mant > QWord($8000000000000000) then
          Bits := 1
        else
          Bits := 0;
      end
      else
      begin
        Shift := 12 - Exp;
        Bits := Mant shr Shift;
        Half := QWord(1) shl (Shift - 1);
        Rem := Mant and ((Half shl 1) - 1);
        if (Rem > Half) or ((Rem = Half) and ((Bits and 1) <> 0)) then
          Inc(Bits);
      end;
    end
    else
    begin
      RoundedMant := Mant shr 11;
      Rem := Mant and $7FF;
      if (Rem > $400) or ((Rem = $400) and ((RoundedMant and 1) <> 0)) then
      begin
        Inc(RoundedMant);
        if (RoundedMant and (QWord(1) shl 53)) <> 0 then
        begin
          RoundedMant := RoundedMant shr 1;
          Inc(Exp);
        end;
      end;
      if Exp >= 2047 then
        Bits := QWord($7FF0000000000000)
      else
        Bits := (QWord(Exp) shl 52) or (RoundedMant and QWord($000FFFFFFFFFFFFF));
    end;
  end;
  if Sign then
    Bits := Bits or QWord($8000000000000000);
  Move(Bits, Result, SizeOf(Result));
end;
{$ENDIF}
{$ENDIF}

{ @routine $89E618 TBinaryReader_Read }
procedure TBinaryReader.Read(var Buffer; Count: Integer);
begin
   FStream.Read(Buffer, Count);
end;
{ @end $89E618 }

{ @routine $89E624 TBinaryReader_ReadValue }
function TBinaryReader.ReadValue: TValueType;
var
   Tag : Byte;
begin
   Tag:=0;
   FStream.Read(Tag, 1);
   Result:=TValueType(Tag);
end;
{ @end $89E624 }

{ @routine $89E63C TBinaryReader_NextValue }
function TBinaryReader.NextValue: TValueType;
var
   pos : Int64;
begin
   pos:=FStream.Position;
   Result:=ReadValue;
   FStream.Position:=pos;
end;
{ @end $89E63C }

{ @routine $89E674 TBinaryReader_ReadInteger }
function TBinaryReader.ReadInteger: Integer;
var
   tempShort : ShortInt;
   tempSmallInt : SmallInt;
begin
   case ReadValue of
      vaInt8  : begin
         Read(tempShort, 1);
         Result:=tempShort;
      end;
      vaInt16 : begin
         Read(tempSmallInt, 2);
         Result:=tempSmallInt;
      end;
      vaInt32 : Read(Result, 4);
   else
      Result:=0;
      ReadTypeError;
   end;
end;
{ @end $89E674 }

{ @routine $89E6E8 TBinaryReader_ReadBoolean }
function TBinaryReader.ReadBoolean: Boolean;
begin
   case ReadValue of
      vaTrue : Result:=True;
      vaFalse : Result:=False;
   else
      ReadTypeError;
      Result:=False;
   end;
end;
{ @end $89E6E8 }

{ @routine $89E710 TBinaryReader_ReadString }
function TBinaryReader.ReadString: AnsiString;
var
   n : Cardinal;
   vType : TValueType;
begin
   n:=0;
   vType:=ReadValue;
   case Cardinal(vType) of
      Cardinal(vaWString),
      Cardinal(vaInt64)+1 : begin
         Result:=ReadWideString(vType);
         Exit;
      end;
      Cardinal(vaString) :  Read(n, 1);
      Cardinal(vaLString) : Read(n, 4);
   else
      ReadTypeError;
   end;
   SetLength(Result, n);
   if n>0 then
      Read(Result[1], n);
end;
{ @end $89E710 }

{ @routine $89E7E0 TBinaryReader_ReadWideString }
function TBinaryReader.ReadWideString(VType: TValueType): WideString;
var
   n : Cardinal;
   utf8buf : String;
begin
   Read(n , 4);
   case Cardinal(vType) of
      Cardinal(vaWString) : begin
         SetLength(Result, n);
         if n>0 then
            Read(Result[1], n*2);
      end;
      Cardinal(vaInt64)+1 : begin
         SetLength(utf8buf, n);
         if n>0 then begin
            Read(utf8buf[1], n);
            Result:=UTF8ToWideString(utf8buf);
         end;
      end;
   else
      ReadTypeError;
   end;
end;
{ @end $89E7E0 }

{ @routine $89E8AC TBinaryReader_ReadFloat }
function TBinaryReader.ReadFloat: Extended;
{$IFDEF FPC}
{$IFNDEF FPC_HAS_TYPE_EXTENDED}
var
   Raw80 : TExtended80Bytes;
{$ENDIF}
{$ENDIF}
begin
   if ReadValue=vaExtended then begin
      {$IFDEF FPC}
      {$IFNDEF FPC_HAS_TYPE_EXTENDED}
      Read(Raw80, SizeOf(Raw80));
      Result:=Extended80ToDouble(Raw80);
      {$ELSE}
      Read(Result, SizeOf(Result));
      {$ENDIF}
      {$ELSE}
      Read(Result, SizeOf(Result));
      {$ENDIF}
   end else ReadTypeError;
end;
{ @end $89E8AC }

{ @routine $89E8DC TBinaryReader_ReadListBegin }
procedure TBinaryReader.ReadListBegin;
begin
   if ReadValue<>vaList then
      ReadTypeError;
end;
{ @end $89E8DC }

{ @routine $89E8F4 TBinaryReader_ReadListEnd }
procedure TBinaryReader.ReadListEnd;
begin
   if ReadValue<>vaNull then
      ReadTypeError;
end;
{ @end $89E8F4 }

{ @routine $89E90C TBinaryReader_EndOfList }
function TBinaryReader.EndOfList: Boolean;
begin
   Result:=(NextValue=vaNull);
end;
{ @end $89E90C }

{ @routine $89E920 TBinaryWriter_Write }
procedure TBinaryWriter.Write(const Buffer; Count: Integer);
begin
   FStream.Write(Buffer, Count);
end;
{ @end $89E920 }

{ @routine $89E92C TBinaryWriter_WriteInteger }
procedure TBinaryWriter.WriteInteger(Value: Integer);
type
   TIntStruct = packed record
      typ : Byte;
      val : Integer;
   end;
var
   ins : TIntStruct;
begin
   ins.val:=Value;
   if (Value>=Low(ShortInt)) and (Value<=High(ShortInt)) then begin
      ins.typ:=Ord(vaInt8);
      Write(ins, 2);
   end else if (Value>=Low(SmallInt)) and (Value<=High(SmallInt)) then begin
      ins.typ:=Ord(vaInt16);
      Write(ins, 3);
   end else begin
      ins.typ:=Ord(vaInt32);
      Write(ins, 5);
   end;
end;
{ @end $89E92C }

{ @routine $89E988 TBinaryWriter_WriteBoolean }
procedure TBinaryWriter.WriteBoolean(Value: Boolean);
const
  BooleanValueTypes: array[Boolean] of Byte = (Ord(vaFalse), Ord(vaTrue)); // @addr $8FB454
begin
   Write(BooleanValueTypes[Value], 1);
end;
{ @end $89E988 }

{ @routine $89E9A0 TBinaryWriter_WriteString }
procedure TBinaryWriter.WriteString(const Value: AnsiString);
type
   TStringHeader = packed record
      typ : Byte;
      length : Integer;
   end;
var
   sh : TStringHeader;
begin
   sh.Length:=Length(Value);
   if sh.Length<=255 then begin
      sh.typ:=Ord(vaString);
      Write(sh, 2);
      if sh.Length>0 then
         Write(Value[1], sh.Length);
   end else begin
      sh.typ:=Ord(vaLString);
      Write(sh, 5);
      Write(Value[1], sh.Length);
   end;
end;
{ @end $89E9A0 }

{ @routine $89EA1C TBinaryWriter_WriteFloat }
procedure TBinaryWriter.WriteFloat(const Value: Extended);
type
   TExtendedStruct = packed record
      typ : Byte;
      {$IFDEF FPC}
      {$IFNDEF FPC_HAS_TYPE_EXTENDED}
      val : TExtended80Bytes;
      {$ELSE}
      val : Extended;
      {$ENDIF}
      {$ELSE}
      val : Extended;
      {$ENDIF}
   end;
var
   str : TExtendedStruct;
begin
   str.typ:=Ord(vaExtended);
   {$IFDEF FPC}
   {$IFNDEF FPC_HAS_TYPE_EXTENDED}
   DoubleToExtended80(Value, str.val);
   {$ELSE}
   str.val:=Value;
   {$ENDIF}
   {$ELSE}
   str.val:=Value;
   {$ENDIF}
   Write(str, SizeOf(str));
end;
{ @end $89EA1C }

{ @routine $89EA50 TBinaryWriter_WriteListBegin }
procedure TBinaryWriter.WriteListBegin;
const
  ListBeginType: Byte = Ord(vaList); // @addr $8FB458
begin
   Write(ListBeginType, 1);
end;
{ @end $89EA50 }

{ @routine $89EA64 TBinaryWriter_WriteListEnd }
procedure TBinaryWriter.WriteListEnd;
const
  ListEndType: Byte = Ord(vaNull); // @addr $8FB45C
begin
   Write(ListEndType, 1);
end;
{ @end $89EA64 }

procedure TTextReader.ReadLine(const requestedType : AnsiString);
var
   c : Char;
   line : AnsiString;
   p : Integer;
begin
   line:='';
   repeat
      Stream.Read(c, 1);
      if c>=#32 then
         line:=line+c;
   until c=#10;
   line:=Trim(line);
   p:=Pos(' ', line);
   if p>0 then begin
      FValueType:=Copy(line, 1, p-1);
      FData:=Trim(Copy(line, p+1, MaxInt));
   end else begin
      FValueType:=line;
      FData:='';
   end;
   if requestedType<>'' then
      if requestedType<>FValueType then
         raise EFilerException.Create('Invalid type, expected "'
                                      +requestedType+'", found "FValueType".');
end;

procedure TTextReader.Read(var Buffer; Count: Integer);

   function HexCharToInt(const c : Char) : Integer;
   begin
      if c<='9' then
         Result:=Integer(c)-Integer('0')
      else if c<'a' then
         Result:=Integer(c)-Integer('A')+10
      else Result:=Integer(c)-Integer('a')+10;
   end;

var
   i, j : Integer;
begin
   ReadLine(cVTRaw);
   j:=1;
   for i:=0 to Count-1 do begin
      PChar(@Buffer)[i]:=Char((HexCharToInt(FData[j]) shl 4)
                           +HexCharToInt(FData[j+1]));
      Inc(j, 2);
   end;
end;

function TTextReader.NextValue : TValueType;
var
   p : Int64;
begin
   p:=Stream.Position;
   ReadLine;
   if FValueType=cVTInteger then
      Result:=vaInt32
   else if FValueType=cVTFloat then
      Result:=vaExtended
   else if FValueType=cVTString then
      Result:=vaString
   else if FValueType=cVTBoolean then
      if FData=cTrue then
         Result:=vaTrue
      else Result:=vaFalse
   else if FValueType=cVTRaw then
      Result:=vaBinary
   else if FValueType=cVTListBegin then
      Result:=vaList
   else Result:=vaNULL;
   Stream.Position:=p;
end;

function TTextReader.ReadInteger : Integer;
begin
   ReadLine(cVTInteger);
   Result:=StrToInt(FData);
end;

function TTextReader.ReadBoolean : Boolean;
begin
   ReadLine(cVTBoolean);
   Result:=(FData=cTrue);
end;

function TTextReader.ReadString : AnsiString;
var
   i : Integer;
begin
   ReadLine(cVTString);
   Result:='';
   i:=1;
   while i<Length(FData) do begin
      if FData[i]='#' then begin
         Result:=Result+Char(StrToInt(Copy(FData, i+1, 3)));
         Inc(i, 3);
      end else Result:=Result+FData[i];
      Inc(i);
   end;
   Assert(FData[i]='.', 'Invalid stored string.');
end;

function TTextReader.ReadFloat : Extended;
var
   oldDc : Char;
begin
   // The text archive uses the Int tag for both integer and floating-point values.
   ReadLine(cVTInteger);
   oldDc:=DecimalSeparator;
   DecimalSeparator:='.';
   Result:=StrToFloat(FData);
   DecimalSeparator:=oldDc;
end;

procedure TTextReader.ReadListBegin;
begin
   ReadLine(cVTListBegin);
end;

procedure TTextReader.ReadListEnd;
begin
   ReadLine(cVTListEnd);
end;

function TTextReader.EndOfList : Boolean;
var
   p : Int64;
begin
   p:=Stream.Position;
   ReadLine;
   Result:=(FValueType=cVTListEnd);
   Stream.Position:=p;
end;

constructor TTextWriter.Create(Stream: TStream);
begin
   inherited;
end;

destructor TTextWriter.Destroy;
begin
   inherited;
end;

procedure TTextWriter.WriteLine(const valueType, data : AnsiString);
var
   buf : AnsiString;
begin
   buf:=StringOfChar(' ', FIndentLevel)+valueType+' '+data+#13#10;
   Stream.Write(buf[1], Length(buf));
end;

procedure TTextWriter.Write(const Buffer; Count: Integer);
const
   cNibbleToHex : PChar = '0123456789ABCDEF';
var
   i, j, b : Integer;
   data : AnsiString;
begin
   SetLength(data, Count*2);
   j:=1;
   for i:=0 to Count-1 do begin
      b:=Integer(PChar(@Buffer)[i]);
      data[j]:=cNibbleToHex[b shr 4];
      data[j+1]:=cNibbleToHex[b and 15];
      Inc(j, 2);
   end;
   WriteLine(cVTRaw, data);
end;

procedure TTextWriter.WriteInteger(Value : Integer);
begin
   WriteLine(cVTInteger, IntToStr(Value));
end;

procedure TTextWriter.WriteBoolean(Value : Boolean);
begin
   if Value then
      WriteLine(cVTBoolean, cTrue)
   else WriteLine(cVTBoolean, cFalse);
end;

procedure TTextWriter.WriteString(const Value : AnsiString);
var
   i : Integer;
   s : AnsiString;
begin
   s:='';
   for i:=1 to Length(Value) do
      if Value[i]>=#32 then
         s:=s+Value[i]
      else s:=s+Format('#%.3d', [Integer(Value[i])]);
   WriteLine(cVTString, s+'.');
end;

procedure TTextWriter.WriteFloat(const Value : Extended);
begin
   WriteLine(cVTInteger, FloatToStr(Value));
end;

procedure TTextWriter.WriteListBegin;
begin
   WriteLine(cVTListBegin, '');
   Inc(FIndentLevel, 3);
end;

procedure TTextWriter.WriteListEnd;
begin
   Dec(FIndentLevel, 3);
   WriteLine(cVTListEnd, '');
end;

initialization
end.
